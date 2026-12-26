# Lab 32 reviewed execution records

[Lab results](../README.md) · [Handover](../OPERATIONS-HANDOVER.md) · [Public checksums](../SHA256SUMS.txt)

The supplied screenshot ZIP contained the same final evidence ZIP as the separately uploaded post-cleanup archive. Its CRC validation and all seven manifest hashes passed. The files below and the archive are preserved byte-for-byte; the original manifest retains its relative paths. Run `sha256sum -c SHA256SUMS.txt` from this artifacts directory to verify the seven extracted records.

| Record | Meaning |
|---|---|
| [Original evidence ZIP](lab32-final-evidence.zip) | Operator-provided final archive, including cleanup; not a source-code or full deployment-template export |
| [Original manifest](SHA256SUMS.txt) | Seven original record hashes |
| [Capture time](evidence/capture-time.txt) | Configuration snapshot at 2026-12-26T22:34:42Z |
| [Worker final state](evidence/worker-final.json) | Running B2s_v2, private IP/no public IP, SystemAssigned and exact Ubuntu image version |
| [Storage security](evidence/storage-security-final.json) | Public networking/key/anonymous disabled, HTTPS true and minimum TLS 1.2 |
| [Blob protection](evidence/blob-protection-final.json) | Seven-day Blob/container soft delete enabled; Versioning null, not normalized to false |
| [Final ARM inventory](evidence/final-resource-inventory.txt) | Thirteen resource entries before deletion; not a complete child-resource inventory |
| [Cleanup time](evidence/cleanup-time.txt) | Group absence check at 2026-12-26T22:44:42Z |
| [Group existence result](evidence/group-exists-after-cleanup.txt) | false |

The archive contains no private SSH key, raw principal ID, full subscription resource path, access token or local credential file. The test scripts are visible in conversation/captures but were not supplied as original source files; no reconstructed script is presented as original execution evidence. Access-test and role-change results are established by the screenshots. Key deletion is an operator confirmation. Posted cost, final invoice and unrelated shared resources were not audited by these records.
