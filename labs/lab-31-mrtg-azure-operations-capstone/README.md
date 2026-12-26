# Lab 31 — MRTG Azure operations capstone

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Validated](https://img.shields.io/badge/Status-Validated-2E7D32)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Evidence gallery](screenshots/README.md) · [Cost ledger](../../docs/cost-ledger.md)

**Published evidence:** 27 screenshots · [Checksums](SHA256SUMS.txt) · [Execution artifacts](artifacts/README.md).

## Outcome

**Deployed a private Azure document-processing worker from Bicep, verified managed-identity permissions, recovered from a controlled NSG fault and restored a damaged Blob from its original service-side version.** The restored SHA-256 matched the baseline. Storage logs linked successful operations and restricted-container denials to the worker’s identity fingerprint.

Execution and cleanup ran December 5, 2026, America/Chicago. A reviewed parameter change was deployed incrementally and access retested without overwriting the proof. The lab group returned exists=false and temporary SSH-key absence was confirmed. Shared Network Watchers remain. The December 13 cost review showed USD 0.18 in posted December usage; final billing and permanent Log Analytics data purge remain unverified.

## Business problem

MRTG needs an administrator to deploy and operate an identity-based workload, distinguish network admission from data authorization, investigate observed failures, recover damaged data and remove temporary resources. The capstone combines those controls in one disposable environment rather than treating successful configuration as proof of working access or recovery.

## Environment and decisions

| Component | Executed configuration |
|---|---|
| Resource group | `rg-mrtg-lab31-capstone`, East US |
| Governance tags | Environment=Lab; Project=MRTG-AZ104-Administration; Lab=Lab-31; Owner=MRTG-Cloud-Operations; template adds Revision=baseline, later reviewed |
| Preflight | East US regional vCPUs 0/14, Bsv2 0/4; Standard_B2s_v2 restrictions empty; subscription Enabled; required providers Registered |
| Worker | `vm-mrtg-lab31-worker`, Ubuntu 22.04 Gen2 image `22.04.202611110`, Standard_B2s_v2, 32-GiB Standard SSD OS disk |
| Identity | System-assigned; Storage Blob Data Contributor on `operations` container only; no data grant on `restricted` |
| Network | `vnet-mrtg-lab31`, 10.31.0.0/16; worker subnet 10.31.1.0/24; worker IP 10.31.1.4; no VM public IP |
| Storage | `stmrtgl31jitt2uviim4sy`, StorageV2 Standard LRS Hot; private `operations` and `restricted` containers |
| Storage admission | Public networking disabled, Shared Key/anonymous access false, HTTPS required, minimum TLS 1.2, trusted-service bypass None in source |
| Private access | Blob private endpoint 10.31.2.4 in 10.31.2.0/24; privatelink.blob.core.windows.net zone and VNet link |
| Outbound connectivity | Standard NAT gateway plus its Standard public IP; explicit egress for VM-agent/Run Command operations; no inbound NAT listener |
| Network rules | Source NSG denies inbound; temporary priority-200 outbound TCP deny targeted 10.31.1.4/32 to 10.31.2.4/32 port 443 |
| Data protection | Blob versioning and seven-day Blob/container soft delete configured; version-based overwrite recovery tested |
| Telemetry | StorageRead/StorageWrite/StorageDelete diagnostic categories to `law-mrtg-lab31`; configured retention 30 days and daily cap 0.1 GB |
| Administration | Existing administrator invokes VM Run Command; data requests use the VM’s managed identity, without keys or SAS |

The worker intentionally writes and restores its own operations documents, so scoped Contributor is required by the tested task. It is not a read-only worker. The separate restricted container provides the negative permission test. No PIM, premium identity trial, Bastion, Azure Firewall, Recovery Services vault or public VM endpoint was introduced. NAT is outbound connectivity, not an application firewall; default outbound NSG behavior is not claimed as comprehensive egress filtering.

## Work performed

1. Created the empty tagged group and checked both quota tiers plus SKU restrictions.
2. Uploaded the deployment preparation package, verified checksums and providers, generated a temporary local SSH key and pinned the Ubuntu image version. Validation/what-if showed 17 Create entries before deployment; no workload resources were created by preparation.
3. Deployed `lab31-baseline` successfully. Read back the running VM, identity and disabled storage public/key/anonymous settings. Corrected the CLI HTTPS query property and confirmed true. Run Command resolved the Blob host to 10.31.2.4.
4. Used the VM identity to create the synthetic operations proof (HTTP 201), read/hash it (200), record its original Blob version and observe restricted-container listing 403 / AuthorizationPermissionMismatch.
5. Prepared a second parameter file changing only deploymentRevision. The first summary parser failed on delta=null; a null-safe reader recovered the preview. The reviewed plan showed 16 Modify, 2 Ignore, 1 NoChange, with provider/default/reference differences as well as revision tags. Source checksums and role-principal/definition comparisons were checked before incremental deployment. `lab31-reviewed` succeeded; the actual VM tag was reviewed and identity tests still passed with unchanged proof/hash/version.
6. Ran a fresh authenticated Blob read before injecting the scoped NSG deny. The new request timed out while DNS remained private. IP flow verification named securityRules/Deny-Lab31-Blob-HTTPS. Removing the rule restored HTTP 200 and the original hash; temporary-rule count was zero.
7. Verified the original Azure Blob version before damage, overwrote only the synthetic proof, observed a changed hash, fetched the original historical version again after damage and uploaded its bytes as a new current Blob version. The restored hash matched the original.
8. Queried StorageBlobLogs for operation/status/authentication and the recovery sequence. Compared the requester fingerprint with a hash of the live VM principal, without publishing its raw Object ID.
9. Preserved source/results in an execution ZIP, deleted the group, recorded retained Network Watchers and removed the temporary private/public SSH-key files with absence checks.

## Validation results

| Test | Observed result | Evidence |
|---|---|---|
| Initial deployment | Succeeded; 17 Create preview entries; managed disk created with VM | [What-if](screenshots/lab31-bicep-what-if.png), [deployment](screenshots/lab31-baseline-deployment-result.png) |
| VM/storage boundary | Running, 10.31.1.4, no public IP, SystemAssigned; HTTPS true and public/key/anonymous access disabled | [Initial readback](screenshots/lab31-baseline-security-check.png), [corrected readback/data tests](screenshots/lab31-managed-identity-boundary.png) |
| Private DNS | Blob host resolves to 10.31.2.4 | [DNS check](screenshots/lab31-private-dns-check.png) |
| Data permissions | Operations create 201/read 200; restricted list 403 AuthorizationPermissionMismatch | [Identity checks](screenshots/lab31-managed-identity-boundary.png) |
| Reviewed change | Only revision parameter changed; deployment Succeeded; actual VM revision reviewed | [Role/source review](screenshots/lab31-tag-change-role-review.png), [applied change](screenshots/lab31-tag-change-applied.png) |
| Post-change workload | Existing proof not overwritten; original hash/version; restricted list still denied | [Retest](screenshots/lab31-post-change-identity-check.png) |
| Network failure/recovery | 200 → timeout → 200; named IP-flow deny; same hash; fault rule count 0 | [Baseline](screenshots/lab31-network-baseline.png), [fault/recovery](screenshots/lab31-network-fault-and-recovery.png) |
| Data recovery | Damaged hash differs; historical-version retrieval after damage; restored original hash and new current version | [Recovery](screenshots/lab31-blob-version-recovery.png), [execution summary](artifacts/data-recovery/evidence/data-recovery-summary.txt) |
| Storage telemetry | OAuth: GetBlob 200 x9, GetBlob 404 x1, PutBlob 201 x3, restricted ListBlobs 403 x2 | [Query summary](screenshots/lab31-storage-operation-summary.png) |
| Identity attribution | Requester fingerprint `ed3e955b14b8` matches live worker principal fingerprint | [Log summary](screenshots/lab31-storage-operation-summary.png), [worker comparison](screenshots/lab31-worker-identity-fingerprint.png) |
| Recovery telemetry | Seven successful OAuth requests, including historical reads before/after damage and two writes | [Recovery sequence](screenshots/lab31-recovery-log-sequence.png) |
| Cleanup | Group exists=false; task-specific key paths absent; shared watchers retained | [Group](screenshots/lab31-cleanup-group-absent.png), [keys](screenshots/lab31-temporary-keys-removed.png), [watchers](screenshots/lab31-retained-network-watchers.png) |

Observed data hashes:

```text
Original and restored SHA-256:
ea83a585bb10e049e1ebec86a1cafe7fc4aff26ddf332e5229a5e5daa90b7e4b

Controlled-corruption SHA-256:
70785ebf61e0e6c80bf38a8b295ee3586e0001cea7478a79e3fb0b988d435027

Original Blob version: 2026-12-05T18:26:17.3733815Z
New restored version: 2026-12-05T18:49:21.4422016Z
```

Recovery used historical-version GET followed by a current-blob PUT with ETag conditions; it was not a native Copy Blob invocation. No exact request-duration objective, application RTO/RPO or outage recovery guarantee was declared or established.

## Troubleshooting and lessons

- **CLI schema:** The first HTTPS readback used ARM property supportsHttpsTrafficOnly and returned null. The Azure CLI property enableHttpsTrafficOnly returned true; no security setting was changed to fix the query.
- **Preview parser:** A what-if entry had delta=null, producing a local TypeError after Azure had reported Succeeded. Treating absent/null deltas as an empty list fixed the report; no deployment had been applied by the failing parser.
- **What-if limits:** The revision update was not represented as a clean tag-only diff. Preview included provider defaults/read-only fields and an unresolved reference() for principalId. Checksums, the sole parameter difference, existing principal match and unchanged role definition were reviewed; actual deployment and workload readbacks passed. No zero-drift or proof that every predicted property difference was harmless is claimed.
- **Network versus authorization:** The targeted NSG drop caused a transport timeout, while restricted data listing reached Storage and returned an OAuth permission error. The NSG-blocked request need not appear in service-side Storage logs because it may never reach the service.
- **Blob 404:** One logged GetBlob 404 is consistent with the scripted initial existence check before creating the proof; it is retained rather than presented as an unexplained outage.
- **Portal navigation:** The Queries hub and enabled Agent experience obscured the editor; closing the hub, turning Agent off and selecting the visible Simple mode dropdown exposed KQL mode. Query results, not the editor selection alone, establish log ingestion.
- **Control-plane administration:** The existing administrator ran scripts as guest root through Run Command. Blob authorization used the scoped worker identity; least-privilege administrator isolation or protection against a compromised worker was not tested.

## Cleanup and costs

Before cleanup, an ARM resource list captured the worker/disk/NIC, storage, NAT/public IP, private endpoint/generated NIC/DNS and workspace. The execution ZIP opened successfully and required deployment, identity, fault/recovery and data-recovery evidence was checked before deletion. `az group delete` completed and `az group exists` returned false. This establishes the group’s absence; there was no separate post-deletion inventory of every child or permanent purge of retained workspace data.

East US, Central US and West US 2 Network Watchers remained in NetworkWatcherRG and were left unchanged. The task-specific private/public SSH-key paths were removed; absence tests printed LAB31_TEMP_KEYS_REMOVED. Original local parameter files were not exported or claimed deleted. Shared subscription roles/budget and unrelated resources were not revalidated.

Paid components included VM runtime and OS disk, NAT gateway/public IP, Blob private endpoint, storage/versions/operations and possible Log Analytics ingestion. The configured ingestion cap was not a guaranteed spending limit. No numeric session estimate was recorded. The [December 13 Cost Analysis capture](screenshots/lab31-cost-review-2026-12-13.png) filters December 2026 to rg-mrtg-lab31-capstone and shows **USD 0.18 posted usage**: NAT Gateway USD 0.08, Virtual Machines USD 0.07, Virtual Network USD 0.03, Storage below USD 0.01 and Azure DNS below USD 0.01. Displayed service amounts are rounded. This dated snapshot is not a final invoice; credit application, cash spend, final billing and charges outside the group filter remain unverified. Budget None in this billing view does not establish that the subscription has no budget. See the [cost ledger](../../docs/cost-ledger.md).

## Evidence and limits

The [gallery](screenshots/README.md) contains **27 reviewed screenshots**: 24 from the supplied screenshots ZIP, two earlier what-if continuation captures and the December 13 cost review. [Reviewed artifacts](artifacts/README.md) preserve 13 executed-package source files and 15 selected execution records unchanged, with reconstructed hash-verified fixtures, reproduced KQL queries and a derived what-if report clearly labeled. [SHA256SUMS.txt](SHA256SUMS.txt) covers the published image/artifact bytes. Raw identifier-bearing state JSON and the raw execution ZIP are excluded; no private key, token value or original local parameter file is published. Query results are captured in images; original exported result rows were not supplied.

![Scoped network fault, diagnosis and recovery](screenshots/lab31-network-fault-and-recovery.png)

This is a private document-processing/recovery workload, not an externally served web application. It does not establish application-wide recovery, whole-VM/region restore, premium identity governance, production hardening, full effective-access review, permanent data purge or regulatory compliance. Blob/container soft delete was configured; only version-based overwrite recovery was exercised. No hidden-cost or free-lab claim is made.

References: [Bicep what-if limits](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/deploy-what-if) · [Explicit outbound access](https://learn.microsoft.com/en-us/azure/virtual-network/ip-services/default-outbound-access) · [Blob private endpoints](https://learn.microsoft.com/en-us/azure/storage/common/storage-private-endpoints) · [Blob versioning](https://learn.microsoft.com/en-us/azure/storage/blobs/versioning-enable) · [StorageBlobLogs schema](https://learn.microsoft.com/en-us/azure/azure-monitor/reference/tables/storagebloblogs).

[← Lab 30](../lab-30-joiner-mover-leaver-across-services/README.md) · [All labs](../../docs/progress.md) · [Lab 32 →](../lab-32-rebuild-review-and-exam-readiness/README.md)
