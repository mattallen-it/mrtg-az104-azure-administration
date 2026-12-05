#!/usr/bin/env bash
# Prepare and review only: this script never invokes deployment group create.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
umask 077
az account set --subscription 'MRTG-AZ104-Lab-Subscription'
az account show --query '{Subscription:name,State:state}' --output table
lab31_rg='rg-mrtg-lab31-capstone'
lab31_location=$(az group show --name "$lab31_rg" --query location --output tsv)
if [[ "$lab31_location" != 'eastus' ]]; then
  echo 'Expected the existing Lab 31 group in East US; stop and review.' >&2
  exit 1
fi
for lab31_provider in Microsoft.Compute Microsoft.Network Microsoft.Storage Microsoft.OperationalInsights Microsoft.Insights; do
  lab31_state=$(az provider show --namespace "$lab31_provider" --query registrationState --output tsv)
  printf '%s: %s\n' "$lab31_provider" "$lab31_state"
  if [[ "$lab31_state" != 'Registered' ]]; then
    echo 'A required provider is not registered. Stop and share this provider/status; do not deploy yet.' >&2
    exit 1
  fi
done
az bicep version >/dev/null 2>&1 || az bicep install
az bicep build --file main.bicep --outfile main.json
mkdir -p private evidence
chmod 700 private
if [[ ! -f private/lab31_admin && ! -f private/lab31_admin.pub ]]; then
  ssh-keygen -q -t rsa -b 3072 -N '' -C 'MRTG-Lab31' -f private/lab31_admin
fi
if [[ ! -f private/lab31_admin.pub ]]; then
  echo 'Public key is missing; stop rather than overwrite an existing key.' >&2
  exit 1
fi
az vm image show \
  --location eastus \
  --urn 'Canonical:0001-com-ubuntu-server-jammy:22_04-lts-gen2:latest' \
  --query '{version:name,plan:plan,hyperVGeneration:hyperVGeneration}' \
  --output json > evidence/image-metadata.json
python3 - <<'PY'
import json,re
from pathlib import Path
image=json.loads(Path('evidence/image-metadata.json').read_text())
version=image['version']
if not re.fullmatch(r'\d+\.\d+\.\d+',version) or image.get('plan'):
    raise SystemExit('Unexpected image version or marketplace plan. Stop and share the nonsecret image metadata.')
public=Path('private/lab31_admin.pub').read_text().strip()
if not public.startswith('ssh-rsa '):
    raise SystemExit('Unexpected public-key format; stop and review.')
params={'$schema':'https://schema.management.azure.com/schemas/2019-04-01/deploymentParameters.json#','contentVersion':'1.0.0.0','parameters':{'location':{'value':'eastus'},'vmSize':{'value':'Standard_B2s_v2'},'imageVersion':{'value':version},'adminSshPublicKey':{'value':public},'deploymentRevision':{'value':'baseline'}}}
Path('parameters.local.json').write_text(json.dumps(params,indent=2)+'\n')
print('Pinned Ubuntu image version:',version)
print('Only the PUBLIC key is used as a deployment parameter; keep private/ out of screenshots and uploads.')
PY
az deployment group validate \
  --resource-group "$lab31_rg" \
  --template-file main.json \
  --parameters @parameters.local.json \
  --query properties.provisioningState \
  --output tsv
az deployment group what-if \
  --resource-group "$lab31_rg" \
  --template-file main.json \
  --parameters @parameters.local.json \
  --result-format FullResourcePayloads \
  --no-pretty-print > evidence/what-if.json
python3 - <<'PY' | tee evidence/what-if-summary.txt
import json
from collections import Counter
from pathlib import Path
result=json.loads(Path('evidence/what-if.json').read_text())
if result.get('status')!='Succeeded':
    raise SystemExit('What-if did not report Succeeded; stop and review the error.')
print('WHAT-IF STATUS:',result['status'])
counts=Counter()
for change in result.get('changes',[]):
    kind=change['changeType']; counts[kind]+=1
    # Keep raw subscription IDs out of the screenshot-friendly summary.
    resource=change.get('resourceId','').split('/providers/',1)[-1]
    print(f'{kind:12} {resource}')
print('COUNTS:',dict(counts))
print('No workload resources were deployed by prepare.sh.')
print('Review all changes, including Modify/Unsupported/Ignore entries, before deployment.')
PY
