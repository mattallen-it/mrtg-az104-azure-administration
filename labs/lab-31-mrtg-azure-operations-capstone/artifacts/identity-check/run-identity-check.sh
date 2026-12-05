#!/usr/bin/env bash
# This stage creates one synthetic proof blob. It does not deploy new infrastructure.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
umask 077
lab31_rg='rg-mrtg-lab31-capstone'
lab31_vm='vm-mrtg-lab31-worker'
az account set --subscription 'MRTG-AZ104-Lab-Subscription'
mkdir -p evidence
lab31_storage=$(az deployment group show --resource-group "$lab31_rg" --name lab31-baseline --query properties.outputs.storageAccountName.value --output tsv)
if [[ ! "$lab31_storage" =~ ^[a-z0-9]{3,24}$ ]]; then
  echo 'Unexpected storage account name; stop and check the baseline deployment.' >&2
  exit 1
fi
az storage account show \
  --resource-group "$lab31_rg" \
  --name "$lab31_storage" \
  --query '{Name:name,HTTPS:enableHttpsTrafficOnly,PublicNetwork:publicNetworkAccess,SharedKey:allowSharedKeyAccess,Anonymous:allowBlobPublicAccess,TLS:minimumTlsVersion}' \
  --output json > evidence/storage-security-corrected.json
python3 - <<'PY'
from pathlib import Path
import json
config=json.loads(Path('evidence/storage-security-corrected.json').read_text())
print(json.dumps(config,indent=2))
assert config['HTTPS'] is True,'HTTPS requirement not confirmed; stop and investigate before data tests.'
assert config['PublicNetwork']=='Disabled' and config['SharedKey'] is False and config['Anonymous'] is False,'Unexpected storage access configuration; stop and investigate.'
name=config['Name']
source=Path('check-managed-identity.sh.in').read_text()
assert source.count('__LAB31_STORAGE__')==1
Path('check-managed-identity.generated.sh').write_text(source.replace('__LAB31_STORAGE__',name))
PY
az vm run-command invoke \
  --resource-group "$lab31_rg" \
  --name "$lab31_vm" \
  --command-id RunShellScript \
  --scripts @check-managed-identity.generated.sh \
  --output json > evidence/managed-identity-result.json
python3 - <<'PY' | tee evidence/managed-identity-summary.txt
from pathlib import Path
import json
result=json.loads(Path('evidence/managed-identity-result.json').read_text())
messages='\n'.join(entry.get('message','') for entry in result.get('value',[]))
print(messages)
if 'MANAGED_IDENTITY_CHECK=PASS' not in messages:
    raise SystemExit('Managed identity checks did not report PASS. Share this output before retrying or changing permissions.')
PY
