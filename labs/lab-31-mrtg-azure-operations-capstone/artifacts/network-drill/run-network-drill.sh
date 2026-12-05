#!/usr/bin/env bash
# Run in a child Bash process. Only the uniquely named lab fault rule is removed.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
umask 077
az account set --subscription 'MRTG-AZ104-Lab-Subscription'
lab31_rg='rg-mrtg-lab31-capstone'
lab31_vm='vm-mrtg-lab31-worker'
lab31_nsg='nsg-mrtg-lab31-worker'
lab31_rule='Deny-Lab31-Blob-HTTPS'
lab31_armed=0
mkdir -p evidence
restore_rule() {
  if [[ "$lab31_armed" == '1' ]]; then
    echo 'Removing the temporary Blob HTTPS deny rule...'
    if az network nsg rule delete --resource-group "$lab31_rg" --nsg-name "$lab31_nsg" --name "$lab31_rule" --only-show-errors; then
      lab31_armed=0
      echo 'TEMPORARY_RULE_REMOVED'
    else
      echo 'AUTOMATIC RULE REMOVAL FAILED. Run this exact command in Cloud Shell:' >&2
      echo 'az network nsg rule delete -g rg-mrtg-lab31-capstone --nsg-name nsg-mrtg-lab31-worker -n Deny-Lab31-Blob-HTTPS' >&2
      return 1
    fi
  fi
}
trap restore_rule EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
az network nsg rule list --resource-group "$lab31_rg" --nsg-name "$lab31_nsg" --output json > evidence/rules-before.json
lab31_private_ip=$(az network nic show --resource-group "$lab31_rg" --name nic-mrtg-lab31-worker --query 'ipConfigurations[0].privateIPAddress' --output tsv)
if [[ "$lab31_private_ip" != '10.31.1.4' ]]; then
  echo 'Worker IP differs from reviewed drill target; stop.' >&2
  exit 1
fi
python3 - <<'PY'
import json
from pathlib import Path
rules=json.loads(Path('evidence/rules-before.json').read_text())
assert not any(r.get('name')=='Deny-Lab31-Blob-HTTPS' or (r.get('priority')==200 and r.get('direction')=='Outbound') for r in rules),'Fault rule/priority already exists; stop rather than replace it.'
PY
probe() {
  local phase="$1" expected="$2"
  python3 - "$expected" <<'PY'
import sys
from pathlib import Path
source=Path('blob-probe.sh.in').read_text()
assert source.count('__EXPECTED__')==2
Path('blob-probe.generated.sh').write_text(source.replace('__EXPECTED__',sys.argv[1]))
PY
  echo "=== $phase ==="
  az vm run-command invoke --resource-group "$lab31_rg" --name "$lab31_vm" --command-id RunShellScript --scripts @blob-probe.generated.sh --output json > "evidence/$phase.json" || return
  python3 - "evidence/$phase.json" <<'PY' | tee "evidence/$phase.txt"
import json,sys
from pathlib import Path
result=json.loads(Path(sys.argv[1]).read_text())
text='\n'.join(row.get('message','') for row in result.get('value',[]))
print(text)
assert 'PROBE_EXPECTATION=PASS' in text,'Probe failed; retain the actual result.'
PY
}
probe baseline allowed
# Arm rollback before creation so an uncertain create outcome is cleaned up too.
lab31_armed=1
az network nsg rule create \
  --resource-group "$lab31_rg" --nsg-name "$lab31_nsg" --name "$lab31_rule" \
  --priority 200 --direction Outbound --access Deny --protocol Tcp \
  --source-address-prefixes 10.31.1.4/32 --source-port-ranges '*' \
  --destination-address-prefixes 10.31.2.4/32 --destination-port-ranges 443 \
  --description 'Temporary Lab 31 fault; remove after validation.' \
  --query '{Name:name,Direction:direction,Access:access,Source:sourceAddressPrefix,Destination:destinationAddressPrefix,Port:destinationPortRange,Priority:priority}' \
  --output json | tee evidence/fault-rule.json
lab31_blocked=0
for lab31_attempt in 1 2 3; do
  if probe "blocked-attempt-$lab31_attempt" blocked; then
    lab31_blocked=1
    break
  fi
  echo 'Expected timeout not observed; allowing brief propagation before the next fresh connection.'
  sleep 5
done
if [[ "$lab31_blocked" != '1' ]]; then
  echo 'Network timeout was not established; rollback will run. Do not claim a successful drill.' >&2
  exit 1
fi
# Diagnostic failure must not prevent rollback or the recovery probe.
if az network watcher test-ip-flow \
  --resource-group "$lab31_rg" --vm "$lab31_vm" --nic nic-mrtg-lab31-worker \
  --direction Outbound --protocol TCP \
  --local 10.31.1.4:60000 --remote 10.31.2.4:443 \
  --query '{Access:access,Rule:ruleName}' --output json \
  > evidence/ip-flow.json 2> evidence/ip-flow-error.txt; then
  cat evidence/ip-flow.json
  python3 - <<'PY'
import json
from pathlib import Path
result=json.loads(Path('evidence/ip-flow.json').read_text())
if result.get('Access')=='Deny' and 'Deny-Lab31-Blob-HTTPS' in result.get('Rule',''):
    print('IP_FLOW_DIAGNOSIS=PASS')
else:
    print('IP_FLOW_DIAGNOSIS=UNCONFIRMED; retain the actual result.')
PY
else
  echo 'IP_FLOW_DIAGNOSIS=UNAVAILABLE; diagnostic error retained; continuing rollback.'
  cat evidence/ip-flow-error.txt
fi
restore_rule
lab31_restored=0
for lab31_attempt in 1 2 3; do
  if probe "restored-attempt-$lab31_attempt" allowed; then
    lab31_restored=1
    break
  fi
  sleep 5
done
[[ "$lab31_restored" == '1' ]] || { echo 'Access did not recover; stop and share the output.' >&2; exit 1; }
az network nsg rule list --resource-group "$lab31_rg" --nsg-name "$lab31_nsg" --query "[?name=='Deny-Lab31-Blob-HTTPS'] | length(@)" --output tsv > evidence/remaining-fault-rules.txt
[[ "$(cat evidence/remaining-fault-rules.txt)" == '0' ]] || { echo 'Temporary rule still appears; stop and investigate.' >&2; exit 1; }
echo 'NETWORK_FAULT_RECOVERY=PASS'
echo 'Verified: original hash read -> network timeout -> original hash read; temporary rule count=0.'
