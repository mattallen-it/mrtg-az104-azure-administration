# Lab 31 — Managed identity baseline check

This is a prepared runtime check, not evidence of an observed pass. Use after the baseline deployment and private DNS check have succeeded. It creates one synthetic proof blob through the VM's system-assigned managed identity, reads and hashes it, saves the original version ID on the VM, and verifies listing the separate restricted container is denied. No storage key, SAS or new infrastructure is used.

The correct Azure CLI readback property for the HTTPS requirement is `enableHttpsTrafficOnly`; the previous ARM-style query field `supportsHttpsTrafficOnly` returned null. The wrapper checks this and the storage public/key/anonymous settings before running data operations. It makes no configuration change to those settings.

## Run

Upload lab31-managed-identity-check.zip to Cloud Shell, then:

```bash
cd "$HOME/mrtg-lab31"
unzip -n "$HOME/lab31-managed-identity-check.zip" -d identity-check
cd identity-check
sha256sum -c SHA256SUMS.txt
bash run-identity-check.sh
```

Use a fresh extraction directory if changing package revisions. Keep the infrastructure template, parameter file and private SSH key in the original parent directory. This package does not replace them.

Expected output: HTTPS=true, Private endpoint IPv4 in 10.31.2.0/24, operations create HTTP 201 on the first run, operations read HTTP 200, the original SHA-256 and Blob version ID, and restricted listing HTTP 403 / AuthorizationPermissionMismatch, followed by MANAGED_IDENTITY_CHECK=PASS. Capture the corrected configuration as lab31-storage-https-confirmed.png and the runtime result as lab31-managed-identity-boundary.png.

Token values are held only in memory and never printed or written. The baseline file /opt/mrtg/lab31/baseline.json contains only the account host, blob path, original hash and original Blob version ID. It is intentionally retained for the later recovery test. An existing valid proof is read without overwriting it; unexpected existing content or different baseline metadata stops the script. Run Command executes as the existing administrator's management operation; the Blob operations use the worker identity. This does not establish least-privilege VM administration.

If the expected PASS is absent, stop and share the output. A failed authorization check shortly after deployment may require RBAC propagation time; do not add account-wide roles, keys or public storage access to bypass it. Runtime validation, log ingestion and recovery are not claimed until observed. No controlled damage or recovery happens in this stage.

References:
- https://learn.microsoft.com/en-us/azure/storage/common/storage-require-secure-transfer
- https://learn.microsoft.com/en-us/entra/identity/managed-identities-azure-resources/how-to-use-vm-token
- https://learn.microsoft.com/en-us/rest/api/storageservices/authorize-with-azure-active-directory
