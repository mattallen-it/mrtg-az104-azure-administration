# Lab 29 — Regional recovery exercise

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Validated](https://img.shields.io/badge/Status-Validated-2E7D32)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Evidence gallery](screenshots/README.md) · [Cost ledger](../../docs/cost-ledger.md)

**Published evidence:** 28 screenshots · [Checksums](SHA256SUMS.txt).

## Outcome

**Replicated an Ubuntu VM from East US to West US 2, completed an Azure Site Recovery test failover, and verified that the recovered proof file matched the original SHA-256 checksum.** Azure recorded a **2m 29s test failover job** and **1m 11s test cleanup job**. These are service-job durations, not measured end-to-end application RTO.

Preflight ran November 28, 2026; deployment, recovery validation and cleanup ran November 29, America/Chicago. A kernel-module hotfix resolved error 151141 before replication succeeded. All three disposable resource groups were absent in the final subscription-filtered list. The December 1 cost review shows USD 0.78 in posted November usage across all three lab resource groups; final billing and cash spend remain unverified.

## Business problem

MRTG needed evidence that a recovery VM in another Azure region could start and preserve known file content. Replication health alone was insufficient. This exercise retained the running source, tested a recovery copy, compared the recovered bytes, and removed the test and replication resources afterward.

## Environment and decisions

| Component | Observed configuration |
|---|---|
| Source | vm-mrtg-lab29-src in rg-mrtg-lab29-dr, East US; Ubuntu 22.04, Standard_B2s_v2, 2 vCPUs / 8 GiB RAM |
| Security | Trusted Launch, Secure Boot enabled, vTPM disabled in reviewed configuration; no VM public IP |
| Network | vnet-eastus-1 / snet-eastus-1; source private IP 172.16.0.4; NIC NSG nsg-mrtg-lab29-src selected before deployment |
| Guest administration | Azure Run Command; SSH key resource generated; interactive SSH not tested |
| Data | Standard SSD OS disk; synthetic /opt/mrtg/recovery-proof.txt on OS filesystem |
| Quota | East US Bsv2 limit approved to 4 vCPUs; West US 2 approved to 2 vCPUs |
| Target | West US 2, rg-mrtg-lab29-dr-asr, vnet-eastus-1-asr; single instance, no capacity reservation selected |
| Recovery infrastructure | Site-recovery-vault-westus2 and automation account in West US 2; cache storage in East US; all in Site-recovery-vault-RG |
| Replication | Normal churn, Standard_LRS cache, Standard SSD replica, 24-hour-retention-policy, ASR-managed extension updates |
| Test choice | Latest processed point and target VNet selected in guided workflow; separate isolated test-VNet configuration not captured |

The target VNet's name includes eastus, but its West US 2 location was verified in the target group inventory. No dedicated recovery operator role or premium identity license was introduced.

## Work performed

1. Checked subscription state, Recovery Services registration, family quotas and SKU restrictions in candidate regions. Earlier Central US / East US 2 checks were preflight observations, not the final deployment. East US automatic quota adjustment failed; support approval established 4 vCPUs. West US 2's later automatic request established 2 vCPUs.
2. Deployed the source VM with Standard SSD, a NIC NSG and no public IP. Confirmed Running, agent Ready and B2s_v2. An earlier B2ts_v2 selection was corrected before creation.
3. Created a timestamped proof file through Run Command and captured its original SHA-256. Preserved that baseline rather than rerunning file creation.
4. Configured replication toward West US 2. Explicitly created the automation account when the portal required that action before proceeding.
5. Traced the failed deployment to Site Recovery jobs. Generic error 539 contained error 151141: Mobility Service 9.68.7978.1 did not support kernel 6.8.0-1073-azure. A guest check found no alternate installed kernel.
6. Applied Microsoft's downloadable kernel-module hotfix through Run Command. Operator-supplied output reported the matching kernel driver, successful filter-driver load and creation of /dev/involflt. Restarted the failed job and observed successful initial replication/finalization.
7. Verified Protected / Healthy, no configuration issues and no errors. Ran Test failover; Azure recorded start 12:51:51 PM Central and total duration 00:02:29.
8. On the recovery test VM, read the fixture and recomputed SHA-256; both content and checksum matched. Completed test cleanup, confirmed only the source VM remained, disabled replication and deleted the three lab groups.

## Validation results

| Check | Captured result | Meaning |
|---|---|---|
| Source deployment | Complete; Running, agent Ready, B2s_v2, East US, no public IP | Source provisioned |
| Protection failure | Error 151141 names kernel 6.8.0-1073-azure / agent 9.68.7978.1 | Specific cause beneath error 539 |
| Replication after hotfix | Initial replication/finalization successful; Protected / Healthy | Protection established after remediation |
| Pre-test RPO | 2 minutes at November 29, 12:43:18 PM Central | Reported lag snapshot, not a data-loss guarantee |
| Test failover | Succeeded; 12:51:51 PM Central; 2m 29s | Service-job duration, not application RTO |
| Recovered bytes | Original creation timestamp and SHA-256 matched | Static fixture integrity verified |
| Validation time | 2026-11-29T19:14:29Z, 1:14:29 PM Central | Later manual verification, separate from job duration |
| Test cleanup | Succeeded; 1:24:50 PM Central; 1m 11s | Cleanup completed; inventory then showed source only |
| Post-test protection | Healthy / Protected; 0 errors; RPO 4 seconds at 4:56:46 PM Central | Later health snapshot, not the earlier test-point RPO |
| Final cleanup | Replicated-item removal succeeded; three lab groups absent | Named active groups removed in captured subscription scope |

Original and recovered file baseline:

```text
MRTG Lab 29 recovery verification
Created UTC: 2026-11-29T16:37:46Z

SHA-256: eed730e19d29a56e28db6a8d5eba46933d7f75d0cb0620881e737f8f3637eada
```

![Successful test failover and cleanup jobs](screenshots/lab29-asr-test-and-cleanup-jobs-success.png)

## Troubleshooting and lessons

- Check family quota and SKU restrictions in both regions; regional cores alone do not establish deployability. Earlier West US 2 restrictions did not prevent the later approved deployment/test; the captures do not isolate which restriction changed.
- Trace failed ARM deployments to service-job errors before retrying. Ubuntu release support does not establish compatibility with every kernel build.
- Microsoft's newer kernel-module manifest included 6.8.0-1073-azure. The documented hotfix allowed protection without replacing the VM or downgrading its kernel.
- The proposed automation account name was insufficient: the portal required its explicit Create action.
- Use the authoritative job total, 2m 29s. An earlier sum of visible internal steps gave 2m 21s and omitted orchestration overhead. Operator estimates and later verification time are different measures.
- A stale list showed cleanup pending; the later Protected state, successful cleanup job and test-VM absence resolved the state without another cleanup.

## Cleanup and costs

Test cleanup succeeded; only the source remained in the VM list. Replicated-item removal then succeeded. The disable form stated that source replication configuration would not be cleaned up; the source was subsequently deleted with its entire group.

Deleted rg-mrtg-lab29-dr, rg-mrtg-lab29-dr-asr and Site-recovery-vault-RG. The final subscription-filtered list with all locations contained only pre-existing AzureBackupRG_centralus_1 and NetworkWatcherRG. The cache, automation account and vault were in the removed recovery group. A separate deleted-vault/retention audit, local private-key removal and budget revalidation were not captured. Approved quota settings remain after resource deletion.

The [December 1 cost review](screenshots/lab29-cost-review-2026-12-01.png) shows **USD 0.78** in accumulated November 2026 usage, filtered to `rg-mrtg-lab29-dr`, `rg-mrtg-lab29-dr-asr` and `site-recovery-vault-rg`. The displayed services are Virtual Machines USD 0.60, Storage USD 0.09, Bandwidth USD 0.09 and Automation USD 0.00; location totals are East US USD 0.71 and West US 2 USD 0.07. These rounded posted amounts are not a final invoice. No separate Site Recovery service line is shown; this does not establish zero ASR cost. Credit application and cash spend remain unverified. The flat daily graph does not establish post-cleanup runtime, and Budget: None in this billing view does not establish the absence of a subscription budget.

The deployment review displayed USD 0.0832/hour compute and USD 63.14/month including the OS disk; these remain provisioning estimates, not session charges or complete ASR cost. The earlier B2ts_v2 estimate was superseded. See the [cost ledger](../../docs/cost-ledger.md).

## Evidence and limits

The [gallery](screenshots/README.md) contains **28 reviewed screenshots**, including two author-supplied replacements masking subscription IDs. [SHA256SUMS.txt](SHA256SUMS.txt) records the published image bytes. No private SSH key or original script export is included.

Hotfix success was supplied as conversation text, not a screenshot/exported log in the ZIP. The error capture, operator report and successful subsequent replication are distinguished accordingly. The recovered-file Run Command capture lacks a VM resource header; execution on the test VM is operator-confirmed in the guided workflow. The test job independently verifies recovery VM creation/start; a separate test-VM Overview was not supplied.

This was an ASR **test failover**, not an actual outage, production cutover, committed failover, reprotection or failback. One static synthetic file was checked; transactional application recovery, multi-VM dependencies and changing-data loss were not tested. No recovery objectives were formally declared before the run; no objective-attainment claim is made. Reported RPO snapshots and retention configuration are separate from measured job duration. No production-readiness or regulatory-compliance claim is made.

References: [Microsoft kernel-module installation](https://github.com/Azure/Azure-SiteRecovery/blob/main/MobilityAgent/KernelModuleDownloadLinks.md) · [A2A kernel-module manifest](https://github.com/Azure/Azure-SiteRecovery/blob/main/MobilityAgent/AzureToAzure/SupportedKernels/9.68.7991.1/UBUNTU-22.04-64_supported_kernels.txt).

[← Lab 28](../lab-28-backup-with-a-proven-restore/README.md) · [All labs](../../docs/progress.md) · [Lab 30 →](../lab-30-joiner-mover-leaver-across-services/README.md)
