set -eu
python3 - <<'PY'
import hashlib,json,socket,urllib.request,urllib.error,urllib.parse
from datetime import datetime,timezone
from pathlib import Path

root=Path('/opt/mrtg/lab31')
state=json.loads((root/'baseline.json').read_text())
host=state['storage_host']
blob=state['blob_path']
assert blob=='operations/recovery-proof.txt','Unexpected target; stop.'
expected=state['original_sha256']
version=state['original_version_id']
ips=sorted({r[4][0] for r in socket.getaddrinfo(host,443,family=socket.AF_INET)})
assert ips==['10.31.2.4'],'Private endpoint DNS differs; stop.'
opener=urllib.request.build_opener(urllib.request.ProxyHandler({}))
metadata='http://169.254.169.254/metadata/identity/oauth2/token?api-version=2018-02-01&resource=https%3A%2F%2Fstorage.azure.com%2F'
with opener.open(urllib.request.Request(metadata,headers={'Metadata':'true'}),timeout=15) as response:
    token=json.load(response)['access_token']

def request(method,path,body=None,extra=None):
    headers={'Authorization':'Bearer '+token,'x-ms-version':'2023-11-03','User-Agent':'MRTG-Lab31-Recovery'}
    headers.update(extra or {})
    req=urllib.request.Request('https://'+host+'/'+path,data=body,headers=headers,method=method)
    with opener.open(req,timeout=20) as response:
        return response.status,response.headers,response.read()

def get(path):
    status,headers,body=request('GET',path)
    assert status==200,'Expected GET 200'
    return headers,body

def put(body,etag):
    status,headers,_=request('PUT',blob,body,{'x-ms-blob-type':'BlockBlob','Content-Type':'text/plain','If-Match':etag})
    assert status==201,'Expected PUT 201'
    return headers

def sha(body):
    return hashlib.sha256(body).hexdigest()

version_path=blob+'?'+urllib.parse.urlencode({'versionid':version})
current_headers,current=get(blob)
assert sha(current)==expected,'Current blob differs from baseline; do not introduce further damage.'
_,stored=get(version_path)
assert sha(stored)==expected,'Original service-side version is missing or differs; stop before damage.'
print('BASELINE_READ_HTTP: 200')
print('ORIGINAL_SHA256:',expected)
print('ORIGINAL_SERVICE_VERSION:',version)
print('ORIGINAL_VERSION_PREFLIGHT=PASS')

damaged=b'MRTG Lab 31 CONTROLLED CORRUPTION\nThis temporary fixture must be recovered.\n'
damage_sha=sha(damaged)
armed=False
completed=False
try:
    # Arm recovery before PUT: a transport failure can leave an uncertain write outcome.
    armed=True
    put_headers=put(damaged,current_headers['ETag'])
    damaged_headers,observed=get(blob)
    assert sha(observed)==damage_sha and sha(observed)!=expected,'Controlled overwrite was not observed.'
    print('CONTROLLED_OVERWRITE_HTTP: 201')
    print('DAMAGED_SHA256:',sha(observed))
    print('DAMAGE_DIFFERS_FROM_ORIGINAL=True')
    # Fetch the old version again AFTER damage; do not restore from a local fixture.
    _,recovered=get(version_path)
    assert sha(recovered)==expected,'Original version did not match after damage.'
    restored_headers=put(recovered,damaged_headers['ETag'])
    _,restored=get(blob)
    assert sha(restored)==expected,'Restored current blob hash mismatch.'
    restored_version=restored_headers.get('x-ms-version-id')
    assert restored_version and restored_version!=version,'Expected a new current version.'
    record={'utc':datetime.now(timezone.utc).isoformat(),'source_version':version,'restored_version':restored_version,'original_sha256':expected,'damaged_sha256':damage_sha,'restored_sha256':sha(restored),'source':'Azure Blob historical-version GET after controlled overwrite','result':'PASS'}
    (root/'recovery-result.json').write_text(json.dumps(record,indent=2)+'\n')
    completed=True
    print('HISTORICAL_VERSION_READ_HTTP: 200')
    print('RESTORE_UPLOAD_HTTP: 201')
    print('RESTORED_SHA256:',sha(restored))
    print('NEW_CURRENT_VERSION:',restored_version)
    print('RESTORED_HASH_MATCH=True')
finally:
    if armed and not completed:
        print('Recovery test failed; checking the current blob before fallback recovery.')
        try:
            now_headers,now=get(blob)
            if sha(now)==expected:
                print('FALLBACK_STATE: Original hash already present.')
            elif sha(now)==damage_sha:
                _,safe=get(version_path)
                assert sha(safe)==expected
                put(safe,now_headers['ETag'])
                _,check=get(blob)
                assert sha(check)==expected
                print('FALLBACK_RECOVERY=PASS; the drill itself did not complete successfully.')
            else:
                print('FALLBACK_STOP: Unexpected concurrent content; no overwrite attempted.')
        except Exception as error:
            print('FALLBACK_RECOVERY=FAILED:',type(error).__name__)
            print('Retain the VM, storage and original version metadata; stop and share output.')
if completed:
    print('DATA_VERSION_RECOVERY=PASS')
PY
