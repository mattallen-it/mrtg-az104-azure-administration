#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
umask 077
az account set --subscription 'MRTG-AZ104-Lab-Subscription'
mkdir -p evidence
az vm run-command invoke \
  --resource-group rg-mrtg-lab31-capstone \
  --name vm-mrtg-lab31-worker \
  --command-id RunShellScript \
  --scripts @recover-proof.sh \
  --output json > evidence/data-recovery-result.json
python3 - <<'PY' | tee evidence/data-recovery-summary.txt
import json
from pathlib import Path
result=json.loads(Path('evidence/data-recovery-result.json').read_text())
text='\n'.join(row.get('message','') for row in result.get('value',[]))
print(text)
assert 'DATA_VERSION_RECOVERY=PASS' in text,'Data recovery did not complete; retain resources and share the actual output.'
PY
