# Lab 31 — Controlled Blob damage and version recovery

Prepared runtime drill. This modifies only operations/recovery-proof.txt in the disposable Lab 31 storage account. It uses the original service-side version ID recorded by the earlier identity check. It does not introduce further damage if the original version is unavailable or current content no longer matches the baseline.

## Run after the network drill succeeds

Upload lab31-data-version-recovery.zip to Cloud Shell, then:

```bash
cd "$HOME/mrtg-lab31"
unzip -n "$HOME/lab31-data-version-recovery.zip" -d data-recovery
cd data-recovery
sha256sum -c SHA256SUMS.txt
bash run-data-recovery.sh
```

## Sequence and evidence

1. Read current content and the preserved original version from Blob Storage and verify both match the original hash.
2. Overwrite the current synthetic blob with explicitly labeled corruption, conditioned on the current ETag.
3. Read the damaged content and verify its hash differs.
4. Fetch the ORIGINAL historical version from Blob Storage again, AFTER damage, then upload those recovered bytes as the new current blob, conditioned on the damaged version's ETag.
5. Verify a new current version and the restored original SHA-256. Preserve the original baseline metadata and write a separate /opt/mrtg/lab31/recovery-result.json.

Expected final marker: DATA_VERSION_RECOVERY=PASS. Capture the original/damaged/restored hashes and version evidence as lab31-blob-version-recovery.png. This is version-based recovery by historical-version GET followed by a current-blob upload, not a native Copy Blob invocation, soft-delete recovery, VM restore, backup-vault restore or measured RTO/RPO. No original fixture bytes from the local script are used for restoration.

The worker's scoped Blob Data Contributor permits its intended operations/recovery writes. No roles, Shared Key setting, SAS or public network access are changed. Access tokens stay only in memory. ETag conditions avoid overwriting unexpected concurrent changes. On a caught failure after the damage attempt, fallback recovery tries the original service version only when the current content matches the known corruption; unexpected content is preserved. If the VM process is killed, the network is unavailable, authorization fails or fallback fails, recovery is not guaranteed. Retain all resources and original version metadata and share the result; do not proceed to cleanup.

Syntax and offline simulated-request checks are preparation only. Live damage/recovery success is claimed only after observed output. Log Analytics validation and final cleanup follow this step.

References:
- https://learn.microsoft.com/en-us/azure/storage/blobs/versioning-enable
- https://learn.microsoft.com/en-us/rest/api/storageservices/get-blob
