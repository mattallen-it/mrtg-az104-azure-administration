# Lab 31 — Evidence gallery

[Lab results](../README.md) · [Portfolio](../../../README.md) · [All labs](../../../docs/progress.md) · [Cost ledger](../../../docs/cost-ledger.md)

[Reviewed artifacts](../artifacts/README.md) · [Checksums](../SHA256SUMS.txt)

**27 published screenshots.**

## Screenshot index

| Screenshot | Observation and scope |
|---|---|
| [lab31-baseline-deployment-result.png](lab31-baseline-deployment-result.png) | Baseline deployment Succeeded; worker, storage and workspace outputs shown. |
| [lab31-baseline-security-check.png](lab31-baseline-security-check.png) | Worker 10.31.1.4, no public IP and SystemAssigned identity; public/key/anonymous storage access disabled. HTTPS=null was a query-name error, corrected in the identity check. |
| [lab31-bicep-what-if.png](lab31-bicep-what-if.png) | Checksums/providers passed; Ubuntu image pinned; validation/what-if succeeded with 17 Create entries. Preview did not deploy resources. |
| [lab31-blob-version-recovery.png](lab31-blob-version-recovery.png) | Controlled overwrite changed SHA-256; old service version fetched after damage and uploaded as current; restored hash matches and DATA_VERSION_RECOVERY=PASS. |
| [lab31-cleanup-group-absent.png](lab31-cleanup-group-absent.png) | Group deletion completed; az group exists returned false. |
| [lab31-cost-review-2026-12-13.png](lab31-cost-review-2026-12-13.png) | December 13 review of December 2026 filtered to the lab group: Actual USD 0.18; NAT Gateway 0.08, VMs 0.07, Virtual Network 0.03, Storage and Azure DNS each below 0.01. Final invoice/credits/cash unverified; billing scope masked. |
| [lab31-eastus-b2sv2-sku-check.png](lab31-eastus-b2sv2-sku-check.png) | Subscription Enabled; Standard_B2s_v2 restrictions empty. This does not guarantee runtime capacity. |
| [lab31-eastus-bsv2-quota.png](lab31-eastus-bsv2-quota.png) | East US Bsv2 vCPU usage 0 of limit 4 before deployment. |
| [lab31-eastus-regional-quota.png](lab31-eastus-regional-quota.png) | East US total regional vCPU usage 0 of limit 14 before deployment. |
| [lab31-evidence-archive-created.png](lab31-evidence-archive-created.png) | Source and runtime evidence ZIP created; root private directory and local parameter files excluded. Raw ZIP is withheld from public publication. |
| [lab31-final-resource-inventory.png](lab31-final-resource-inventory.png) | Pre-cleanup resource inventory includes NAT/public IP, worker/disk, private endpoint/DNS and Log Analytics; this is an ARM resource list, not a full child-resource audit. |
| [lab31-managed-identity-boundary.png](lab31-managed-identity-boundary.png) | Corrected HTTPS=true; Entra managed-identity create 201/read 200, original hash/version and restricted list 403. |
| [lab31-network-baseline.png](lab31-network-baseline.png) | Before fault: private DNS 10.31.2.4, Blob GET 200 and original hash. |
| [lab31-network-fault-and-recovery.png](lab31-network-fault-and-recovery.png) | Scoped outbound deny caused timeout; IP flow named Deny-Lab31-Blob-HTTPS; removal restored GET 200/hash; remaining temporary-rule count zero. |
| [lab31-post-change-identity-check.png](lab31-post-change-identity-check.png) | Actual VM revision reviewed; proof existed and was not overwritten; hash/version stable and restricted listing remained denied. |
| [lab31-private-dns-check.png](lab31-private-dns-check.png) | VM resolved Blob hostname to 10.31.2.4 and PRIVATE_DNS_CHECK=PASS. |
| [lab31-recovery-log-sequence.png](lab31-recovery-log-sequence.png) | Seven OAuth operations; historical-version reads before and after the damage write, then restore write and final read. Times displayed in UTC. |
| [lab31-resource-group-created.png](lab31-resource-group-created.png) | Empty East US resource group with four expected lab tags; subscription ID masked. |
| [lab31-retained-network-watchers.png](lab31-retained-network-watchers.png) | East US, Central US and West US 2 Network Watchers retained in shared NetworkWatcherRG. |
| [lab31-storage-operation-summary.png](lab31-storage-operation-summary.png) | OAuth: GetBlob 200 x9, GetBlob 404 x1, PutBlob 201 x3, restricted ListBlobs 403 x2; requester fingerprint ed3e955b14b8. |
| [lab31-tag-change-applied.png](lab31-tag-change-applied.png) | Incremental reviewed deployment Succeeded; revision reviewed. |
| [lab31-tag-change-role-review.png](lab31-tag-change-role-review.png) | Checksums unchanged; only deploymentRevision parameter changed; existing role principal matches VM and preview principal is unresolved reference(); role definition unchanged. |
| [lab31-tag-change-what-if-1.png](lab31-tag-change-what-if-1.png) | Earlier separately supplied preview capture: intended revision changes plus provider/default/reference differences, not a clean tag-only diff. |
| [lab31-tag-change-what-if-2.png](lab31-tag-change-what-if-2.png) | Continuation: property-level differences and totals Modify 16, Ignore 2, NoChange 1; no resource-level Create/Delete. |
| [lab31-temporary-keys-removed.png](lab31-temporary-keys-removed.png) | Task-specific private/public key paths removed; absence tests printed LAB31_TEMP_KEYS_REMOVED. |
| [lab31-what-if-summary-parser-error.png](lab31-what-if-summary-parser-error.png) | Azure what-if Succeeded, but first local summary parser failed on delta=null; fixed by treating null as an empty list. |
| [lab31-worker-identity-fingerprint.png](lab31-worker-identity-fingerprint.png) | Live VM principal hashed locally to ed3e955b14b8, matching StorageBlobLogs requester fingerprint; raw Object ID not displayed. |

## Capture notes

Execution and cleanup: December 5, 2026, America/Chicago. Twenty-four PNGs retain their supplied screenshots-ZIP bytes. Two earlier supplied what-if PNGs are included as numbered continuation captures. The nested raw execution ZIP is excluded because raw what-if and NSG-state exports contain identifiers; reviewed source and selected nonsecret records are published separately. A December 13 cost follow-up shows USD 0.18 posted December usage for the lab group; it is not a final invoice. The cost image is a PNG encoding of the supplied WebP with identical decoded pixels. No exported KQL result rows were supplied. Query screenshots show UTC timestamps.

| Screenshot | Capture note |
|---|---|
| [lab31-baseline-deployment-result.png](lab31-baseline-deployment-result.png) | Baseline deployment Succeeded; worker, storage and workspace outputs shown. |
| [lab31-baseline-security-check.png](lab31-baseline-security-check.png) | Worker 10.31.1.4, no public IP and SystemAssigned identity; public/key/anonymous storage access disabled. HTTPS=null was a query-name error, corrected in the identity check. |
| [lab31-bicep-what-if.png](lab31-bicep-what-if.png) | Checksums/providers passed; Ubuntu image pinned; validation/what-if succeeded with 17 Create entries. Preview did not deploy resources. |
| [lab31-blob-version-recovery.png](lab31-blob-version-recovery.png) | Controlled overwrite changed SHA-256; old service version fetched after damage and uploaded as current; restored hash matches and DATA_VERSION_RECOVERY=PASS. |
| [lab31-cleanup-group-absent.png](lab31-cleanup-group-absent.png) | Group deletion completed; az group exists returned false. |
| [lab31-cost-review-2026-12-13.png](lab31-cost-review-2026-12-13.png) | December 13 review of December 2026 filtered to the lab group: Actual USD 0.18; NAT Gateway 0.08, VMs 0.07, Virtual Network 0.03, Storage and Azure DNS each below 0.01. Final invoice/credits/cash unverified; billing scope masked. |
| [lab31-eastus-b2sv2-sku-check.png](lab31-eastus-b2sv2-sku-check.png) | Subscription Enabled; Standard_B2s_v2 restrictions empty. This does not guarantee runtime capacity. |
| [lab31-eastus-bsv2-quota.png](lab31-eastus-bsv2-quota.png) | East US Bsv2 vCPU usage 0 of limit 4 before deployment. |
| [lab31-eastus-regional-quota.png](lab31-eastus-regional-quota.png) | East US total regional vCPU usage 0 of limit 14 before deployment. |
| [lab31-evidence-archive-created.png](lab31-evidence-archive-created.png) | Source and runtime evidence ZIP created; root private directory and local parameter files excluded. Raw ZIP is withheld from public publication. |
| [lab31-final-resource-inventory.png](lab31-final-resource-inventory.png) | Pre-cleanup resource inventory includes NAT/public IP, worker/disk, private endpoint/DNS and Log Analytics; this is an ARM resource list, not a full child-resource audit. |
| [lab31-managed-identity-boundary.png](lab31-managed-identity-boundary.png) | Corrected HTTPS=true; Entra managed-identity create 201/read 200, original hash/version and restricted list 403. |
| [lab31-network-baseline.png](lab31-network-baseline.png) | Before fault: private DNS 10.31.2.4, Blob GET 200 and original hash. |
| [lab31-network-fault-and-recovery.png](lab31-network-fault-and-recovery.png) | Scoped outbound deny caused timeout; IP flow named Deny-Lab31-Blob-HTTPS; removal restored GET 200/hash; remaining temporary-rule count zero. |
| [lab31-post-change-identity-check.png](lab31-post-change-identity-check.png) | Actual VM revision reviewed; proof existed and was not overwritten; hash/version stable and restricted listing remained denied. |
| [lab31-private-dns-check.png](lab31-private-dns-check.png) | VM resolved Blob hostname to 10.31.2.4 and PRIVATE_DNS_CHECK=PASS. |
| [lab31-recovery-log-sequence.png](lab31-recovery-log-sequence.png) | Seven OAuth operations; historical-version reads before and after the damage write, then restore write and final read. Times displayed in UTC. |
| [lab31-resource-group-created.png](lab31-resource-group-created.png) | Empty East US resource group with four expected lab tags; subscription ID masked. |
| [lab31-retained-network-watchers.png](lab31-retained-network-watchers.png) | East US, Central US and West US 2 Network Watchers retained in shared NetworkWatcherRG. |
| [lab31-storage-operation-summary.png](lab31-storage-operation-summary.png) | OAuth: GetBlob 200 x9, GetBlob 404 x1, PutBlob 201 x3, restricted ListBlobs 403 x2; requester fingerprint ed3e955b14b8. |
| [lab31-tag-change-applied.png](lab31-tag-change-applied.png) | Incremental reviewed deployment Succeeded; revision reviewed. |
| [lab31-tag-change-role-review.png](lab31-tag-change-role-review.png) | Checksums unchanged; only deploymentRevision parameter changed; existing role principal matches VM and preview principal is unresolved reference(); role definition unchanged. |
| [lab31-tag-change-what-if-1.png](lab31-tag-change-what-if-1.png) | Earlier separately supplied preview capture: intended revision changes plus provider/default/reference differences, not a clean tag-only diff. |
| [lab31-tag-change-what-if-2.png](lab31-tag-change-what-if-2.png) | Continuation: property-level differences and totals Modify 16, Ignore 2, NoChange 1; no resource-level Create/Delete. |
| [lab31-temporary-keys-removed.png](lab31-temporary-keys-removed.png) | Task-specific private/public key paths removed; absence tests printed LAB31_TEMP_KEYS_REMOVED. |
| [lab31-what-if-summary-parser-error.png](lab31-what-if-summary-parser-error.png) | Azure what-if Succeeded, but first local summary parser failed on delta=null; fixed by treating null as an empty list. |
| [lab31-worker-identity-fingerprint.png](lab31-worker-identity-fingerprint.png) | Live VM principal hashed locally to ed3e955b14b8, matching StorageBlobLogs requester fingerprint; raw Object ID not displayed. |

### Screenshots

#### lab31-baseline-deployment-result

Baseline deployment Succeeded; worker, storage and workspace outputs shown.

![baseline deployment result](lab31-baseline-deployment-result.png)

#### lab31-baseline-security-check

Worker 10.31.1.4, no public IP and SystemAssigned identity; public/key/anonymous storage access disabled. HTTPS=null was a query-name error, corrected in the identity check.

![baseline security check](lab31-baseline-security-check.png)

#### lab31-bicep-what-if

Checksums/providers passed; Ubuntu image pinned; validation/what-if succeeded with 17 Create entries. Preview did not deploy resources.

![bicep what if](lab31-bicep-what-if.png)

#### lab31-blob-version-recovery

Controlled overwrite changed SHA-256; old service version fetched after damage and uploaded as current; restored hash matches and DATA_VERSION_RECOVERY=PASS.

![blob version recovery](lab31-blob-version-recovery.png)

#### lab31-cleanup-group-absent

Group deletion completed; az group exists returned false.

![cleanup group absent](lab31-cleanup-group-absent.png)

#### lab31-eastus-b2sv2-sku-check

Subscription Enabled; Standard_B2s_v2 restrictions empty. This does not guarantee runtime capacity.

![eastus b2sv2 sku check](lab31-eastus-b2sv2-sku-check.png)

#### lab31-eastus-bsv2-quota

East US Bsv2 vCPU usage 0 of limit 4 before deployment.

![eastus bsv2 quota](lab31-eastus-bsv2-quota.png)

#### lab31-eastus-regional-quota

East US total regional vCPU usage 0 of limit 14 before deployment.

![eastus regional quota](lab31-eastus-regional-quota.png)

#### lab31-evidence-archive-created

Source and runtime evidence ZIP created; root private directory and local parameter files excluded. Raw ZIP is withheld from public publication.

![evidence archive created](lab31-evidence-archive-created.png)

#### lab31-final-resource-inventory

Pre-cleanup resource inventory includes NAT/public IP, worker/disk, private endpoint/DNS and Log Analytics; this is an ARM resource list, not a full child-resource audit.

![final resource inventory](lab31-final-resource-inventory.png)

#### lab31-managed-identity-boundary

Corrected HTTPS=true; Entra managed-identity create 201/read 200, original hash/version and restricted list 403.

![managed identity boundary](lab31-managed-identity-boundary.png)

#### lab31-network-baseline

Before fault: private DNS 10.31.2.4, Blob GET 200 and original hash.

![network baseline](lab31-network-baseline.png)

#### lab31-network-fault-and-recovery

Scoped outbound deny caused timeout; IP flow named Deny-Lab31-Blob-HTTPS; removal restored GET 200/hash; remaining temporary-rule count zero.

![network fault and recovery](lab31-network-fault-and-recovery.png)

#### lab31-post-change-identity-check

Actual VM revision reviewed; proof existed and was not overwritten; hash/version stable and restricted listing remained denied.

![post change identity check](lab31-post-change-identity-check.png)

#### lab31-private-dns-check

VM resolved Blob hostname to 10.31.2.4 and PRIVATE_DNS_CHECK=PASS.

![private dns check](lab31-private-dns-check.png)

#### lab31-recovery-log-sequence

Seven OAuth operations; historical-version reads before and after the damage write, then restore write and final read. Times displayed in UTC.

![recovery log sequence](lab31-recovery-log-sequence.png)

#### lab31-resource-group-created

Empty East US resource group with four expected lab tags; subscription ID masked.

![resource group created](lab31-resource-group-created.png)

#### lab31-retained-network-watchers

East US, Central US and West US 2 Network Watchers retained in shared NetworkWatcherRG.

![retained network watchers](lab31-retained-network-watchers.png)

#### lab31-storage-operation-summary

OAuth: GetBlob 200 x9, GetBlob 404 x1, PutBlob 201 x3, restricted ListBlobs 403 x2; requester fingerprint ed3e955b14b8.

![storage operation summary](lab31-storage-operation-summary.png)

#### lab31-tag-change-applied

Incremental reviewed deployment Succeeded; revision reviewed.

![tag change applied](lab31-tag-change-applied.png)

#### lab31-tag-change-role-review

Checksums unchanged; only deploymentRevision parameter changed; existing role principal matches VM and preview principal is unresolved reference(); role definition unchanged.

![tag change role review](lab31-tag-change-role-review.png)

#### lab31-tag-change-what-if-1

Earlier separately supplied preview capture: intended revision changes plus provider/default/reference differences, not a clean tag-only diff.

![tag change what if 1](lab31-tag-change-what-if-1.png)

#### lab31-tag-change-what-if-2

Continuation: property-level differences and totals Modify 16, Ignore 2, NoChange 1; no resource-level Create/Delete.

![tag change what if 2](lab31-tag-change-what-if-2.png)

#### lab31-temporary-keys-removed

Task-specific private/public key paths removed; absence tests printed LAB31_TEMP_KEYS_REMOVED.

![temporary keys removed](lab31-temporary-keys-removed.png)

#### lab31-what-if-summary-parser-error

Azure what-if Succeeded, but first local summary parser failed on delta=null; fixed by treating null as an empty list.

![what if summary parser error](lab31-what-if-summary-parser-error.png)

#### lab31-worker-identity-fingerprint

Live VM principal hashed locally to ed3e955b14b8, matching StorageBlobLogs requester fingerprint; raw Object ID not displayed.

![worker identity fingerprint](lab31-worker-identity-fingerprint.png)
