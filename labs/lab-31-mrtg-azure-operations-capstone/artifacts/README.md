# Lab 31 reviewed artifacts

[Lab results](../README.md) · [Screenshots](../screenshots/README.md) · [Checksums](../SHA256SUMS.txt)

The supplied execution ZIP contained 43 files. The public subset below preserves 13 executed-package source files and 15 selected execution records byte-for-byte. Source checksums matched the supplied manifests. A nonessential original manifest entry for the deployment ignore file was not included in the operator ZIP; replacement public checksums cover the actual published files. Original package manifests and generated scripts are not republished as separate evidence.

The raw execution ZIP, both raw what-if JSON payloads and the raw pre-fault NSG JSON are excluded; they contain subscription paths and other deployment identifiers. Local parameter files/private keys were already excluded by the operator. No token values or credentials are published. The identity summary was overwritten by the successful post-change rerun; initial fixture creation is evidenced by the screenshot. The two original fixture files below were reconstructed from byte literals in the executed source and independently matched the observed original/corrupted hashes; they are not claimed as original downloads. KQL files reproduce the queries supplied during execution and shown in captures; no original query/result export was supplied. The reviewed what-if summary is derived from raw JSON and deliberately omits property before/after values.

## Original source and records

| Public file | Origin inside supplied execution ZIP | Treatment |
|---|---|---|
| [deployment/main.bicep](deployment/main.bicep) | `main.bicep` | Unchanged executed-package source |
| [deployment/main.json](deployment/main.json) | `main.json` | Unchanged executed-package source |
| [deployment/prepare.sh](deployment/prepare.sh) | `prepare.sh` | Unchanged executed-package source |
| [deployment/README.md](deployment/README.md) | `README.md` | Unchanged executed-package source |
| [identity-check/run-identity-check.sh](identity-check/run-identity-check.sh) | `identity-check/run-identity-check.sh` | Unchanged executed-package source |
| [identity-check/check-managed-identity.sh.in](identity-check/check-managed-identity.sh.in) | `identity-check/check-managed-identity.sh.in` | Unchanged executed-package source |
| [identity-check/README.md](identity-check/README.md) | `identity-check/README.md` | Unchanged executed-package source |
| [network-drill/run-network-drill.sh](network-drill/run-network-drill.sh) | `network-drill/run-network-drill.sh` | Unchanged executed-package source |
| [network-drill/blob-probe.sh.in](network-drill/blob-probe.sh.in) | `network-drill/blob-probe.sh.in` | Unchanged executed-package source |
| [network-drill/README.md](network-drill/README.md) | `network-drill/README.md` | Unchanged executed-package source |
| [data-recovery/run-data-recovery.sh](data-recovery/run-data-recovery.sh) | `data-recovery/run-data-recovery.sh` | Unchanged executed-package source |
| [data-recovery/recover-proof.sh](data-recovery/recover-proof.sh) | `data-recovery/recover-proof.sh` | Unchanged executed-package source |
| [data-recovery/README.md](data-recovery/README.md) | `data-recovery/README.md` | Unchanged executed-package source |
| [evidence/deployment-result.json](evidence/deployment-result.json) | `evidence/deployment-result.json` | Unchanged execution record |
| [evidence/reviewed-deployment-result.json](evidence/reviewed-deployment-result.json) | `evidence/reviewed-deployment-result.json` | Unchanged execution record |
| [evidence/image-metadata.json](evidence/image-metadata.json) | `evidence/image-metadata.json` | Unchanged execution record |
| [evidence/what-if-summary.txt](evidence/what-if-summary.txt) | `evidence/what-if-summary.txt` | Unchanged execution record |
| [evidence/private-dns-check.txt](evidence/private-dns-check.txt) | `evidence/private-dns-check.txt` | Unchanged execution record |
| [evidence/final-resource-inventory.txt](evidence/final-resource-inventory.txt) | `evidence/final-resource-inventory.txt` | Unchanged execution record |
| [identity-check/evidence/managed-identity-summary.txt](identity-check/evidence/managed-identity-summary.txt) | `identity-check/evidence/managed-identity-summary.txt` | Unchanged execution record |
| [identity-check/evidence/storage-security-corrected.json](identity-check/evidence/storage-security-corrected.json) | `identity-check/evidence/storage-security-corrected.json` | Unchanged execution record |
| [network-drill/evidence/baseline.txt](network-drill/evidence/baseline.txt) | `network-drill/evidence/baseline.txt` | Unchanged execution record |
| [network-drill/evidence/blocked-attempt-1.txt](network-drill/evidence/blocked-attempt-1.txt) | `network-drill/evidence/blocked-attempt-1.txt` | Unchanged execution record |
| [network-drill/evidence/restored-attempt-1.txt](network-drill/evidence/restored-attempt-1.txt) | `network-drill/evidence/restored-attempt-1.txt` | Unchanged execution record |
| [network-drill/evidence/ip-flow.json](network-drill/evidence/ip-flow.json) | `network-drill/evidence/ip-flow.json` | Unchanged execution record |
| [network-drill/evidence/fault-rule.json](network-drill/evidence/fault-rule.json) | `network-drill/evidence/fault-rule.json` | Unchanged execution record |
| [network-drill/evidence/remaining-fault-rules.txt](network-drill/evidence/remaining-fault-rules.txt) | `network-drill/evidence/remaining-fault-rules.txt` | Unchanged execution record |
| [data-recovery/evidence/data-recovery-summary.txt](data-recovery/evidence/data-recovery-summary.txt) | `data-recovery/evidence/data-recovery-summary.txt` | Unchanged execution record |

## Reconstructed and derived records

| File | Basis |
|---|---|
| [Original fixture](fixtures/recovery-proof.original.txt) | Executed source literal; original/restored hash matched |
| [Corrupted fixture](fixtures/recovery-proof.corrupted.txt) | Executed source literal; damaged hash matched |
| [Operation summary query](queries/storage-operation-summary.kql) | Supplied query and editor capture |
| [Recovery sequence query](queries/recovery-log-sequence.kql) | Supplied query and editor capture |
| [Reviewed what-if summary](evidence/what-if-reviewed-summary.txt) | Derived property paths and counts; raw IDs/values excluded |

## Execution limits

Source scripts contain intentional synthetic overwrite and temporary network-denial operations. Read their original instructions before reuse; deployed parameters and original environment must be reviewed. This is preserved historical lab code, not a production deployment recommendation. The Log Analytics daily cap is not a hard spending stop. Runtime success, controlled fault/recovery and cleanup are established by the result records and captures, not by the code alone. Exact local private SSH keys and parameter files are intentionally unavailable for reproduction; a rebuild needs a new public key, the recorded image version and reviewed parameter values.
