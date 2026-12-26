# Lab 28 — Backup with a proven restore

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Validated](https://img.shields.io/badge/Status-Validated-2E7D32)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Evidence gallery](screenshots/README.md) · [Cost ledger](../../docs/cost-ledger.md)

**Published evidence:** 30 screenshots · [Checksums](SHA256SUMS.txt).

## Outcome

**Recovered three synthetic files from Azure Backup after controlled deletion and corruption; every restored SHA-256 hash matched the original baseline.** The earlier filesystem-consistent recovery point restored OS/data disks successfully. Only the restored data disk was attached and mounted read-only for validation.

Execution ran November 26–27, 2026 America/Chicago, with a November 28 cost review. Both disposable resource groups were removed and the Lab 28 restore point collection count reached zero. The vault remained soft-deleted with purge scheduled for **December 11, 2026, 11:44:52 AM Central**; permanent purge has not been verified. Posted usage for the two lab groups was **USD 1.49**, with complete final lab cost unverified.

## Business problem

A completed backup job does not establish that damaged business files can be recovered. MRTG needed a recovery test that preserved a known baseline, deliberately damaged disposable data, restored an earlier recovery point, and checked the recovered bytes. Cleanup also needed to account for backup snapshots and service-enforced soft deletion outside the ordinary workload resource group.

## Environment and decisions

| Component | Observed configuration |
|---|---|
| Subscription and region | MRTG-AZ104-Lab-Subscription; Central US; Microsoft.RecoveryServices registered after preflight |
| Workload group | rg-mrtg-lab28-backup; Environment=Lab, Project=MRTG-AZ104-Administration, Lab=Lab-28, Owner=MRTG-Cloud-Operations |
| Source VM | vm-mrtg-lab28-source; Ubuntu 22.04, Standard_B2s_v2, Standard security; Running/Succeeded |
| Network | vnet-mrtg-lab28 10.28.0.0/16; snet-backup 10.28.1.0/24; private IP 10.28.1.4; Standard public IP requested; no added SSH rule |
| Guest administration | Azure Run Command; SSH key generation shown, interactive SSH not tested |
| Original data disk | Requested 4 GiB Standard LRS at LUN 0; guest inventory showed 4G; ext4 mounted at /mnt/lab28-data using UUID in fstab |
| Recovery Services vault | rsv-mrtg-lab28; inspected raw response showed LocallyRedundant storage and AlwaysON soft deletion with 14-day retention |
| DefaultPolicy | V1/Standard AzureIaaSVM policy; daily 14:30 UTC; daily retention 30 days; instant restore snapshot retention 2 days |
| On-demand retention | Requested through December 4, 2026 UTC, independently of the daily policy |
| Restore destination | rg-mrtg-lab28-restore; stmrtgl28restore2ff4f6, Standard LRS StorageV2; HTTPS required, minimum TLS 1.2, anonymous blob access disabled |
| Restore choice | Create new → Restore disks, NoZone; selected point displayed Snapshot and Vault-Standard; restore identity Disabled |

Staging storage had public network access and account-key access enabled. Private endpoints, managed-identity restore permissions, separate backup operator roles and identity authorization denials were not tested. No paid Entra/Microsoft 365 user-license purchase or trial was introduced.

## Work performed

1. Checked the subscription, resource groups, provider registration and regional quota. Registered Microsoft.RecoveryServices and verified Standard_B2s_v2 returned no SKU restrictions before creating the tagged group, vault and source VM.
2. Identified the blank data disk through `/dev/disk/azure/scsi1/lun0`, checked its exact size and lack of existing filesystem/child devices, then formatted ext4. The observed original data device was /dev/sda; the OS used /dev/sdb. These names were observations, not selection assumptions.
3. Created finance.txt, access.csv and recovery-notes.txt under `/mnt/lab28-data/fixtures`. Stored their original SHA-256 manifest on the OS disk at `/var/lib/mrtg-lab28/baseline.sha256`, verified all three, and synchronized writes.
4. Enabled DefaultPolicy protection and requested an on-demand backup. Waited for two completed Backup jobs and confirmed two **FileSystemConsistent** recovery points, around 05:14:59 and 14:39:17 UTC on November 27.
5. Reverified the originals, deleted finance.txt and overwrote recovery-notes.txt with a simulated corruption marker. At 17:15:50 UTC, the baseline check reported the expected missing-file and checksum failures while access.csv remained OK. The baseline manifest was retained.
6. Selected the earlier recovery point in the portal and restored disks into the separate restore group using LRS staging storage. The portal displayed the point as November 26, 11:14:58 PM Central; the CLI list represented the earlier point around November 27, 05:14:59 UTC.
7. After the Restore job completed, inspected both restored disks and attached only the restored data disk to the original VM at **LUN 1**, caching None. Resolved its Azure LUN path, verified size/type and mounted it at `/mnt/lab28-restored` with `ro,noload`.
8. Ran the original manifest against `/mnt/lab28-restored/fixtures`. All three checks returned OK. Stopped backup, requested backup-data deletion, unmounted both filesystems and completed resource cleanup and cost review.

## Validation results

| Check | Captured result | Meaning |
|---|---|---|
| Original baseline | finance.txt, access.csv and recovery-notes.txt: OK | Established pre-damage file hashes |
| Controlled damage | finance.txt failed to open; recovery-notes.txt failed checksum; access.csv OK | The negative test exercised missing and changed content |
| Backup readiness | Two completed Backup jobs; two FileSystemConsistent points | Recovery points existed before damage; application consistency was not established |
| Service restore | Restore Completed; start 2026-11-27 17:30:34 UTC; duration about 1 minute 9 seconds | Observed service-job duration, not end-to-end RTO |
| Restored inventory | Restored OS and data disks Succeeded | Provisioning succeeded; restored OS boot was not tested |
| Disk attachment | Original data LUN 0; restored data LUN 1 | Original damaged volume remained separate |
| Mount protection | /dev/sdc at /mnt/lab28-restored, ext4, ro/relatime/norecovery | Restored volume was read-only with journal replay suppressed |
| Recovered bytes | All three original SHA-256 checks OK | Recovered fixture bytes matched the independent baseline |
| Cleanup | Both lab groups exists=false; lab28 name search empty; targeted restore point collection count 0 | Named active resources removed within the captured query scopes |
| Retention | ProtectionStopped, SoftDeleted=true; vault present in Manage deleted vaults | Deletion request completed while retention remained enforced |

The selected restore point exposed Snapshot and Vault-Standard. This test does not isolate a vault-only recovery path. Recovered files were read and verified on the restored disk; copying them back to the damaged volume, application recovery and booting a restored VM were not tested. No measured RPO or end-to-end RTO is claimed.

## Troubleshooting and lessons

- The first filtered vault query returned null fields because the response contained separate configuration objects with nested `properties`. Inspection of the raw response established LRS storage, AlwaysON soft delete and 14-day retention. The published replacement masks both subscription ID occurrences.
- Disk-size projections returned blank/null despite successful provisioning. Guest `lsblk` plus exact-byte guards established the data-device size before formatting and mounting. A null projection is not evidence of a zero-sized disk.
- Restored ext4 clones can share a filesystem UUID with the original. Resolve the restored LUN explicitly and mount the resulting device read-only; do not select a clone by the shared UUID or format it again.
- A successful DeleteBackupData job did not mean permanent deletion. The next query explicitly showed a soft-deleted item. Its `DeferredDeleteUTC` value was recorded metadata, not proof of an expiry time.
- The backup service left a restore point collection in AzureBackupRG_centralus_1 after workload cleanup. The lab-specific prefix was targeted and its count rechecked instead of deleting the shared group.

## Cleanup and costs

Protection was stopped with backup-data deletion requested; DeleteBackupData completed. The backup item read back ProtectionStopped and SoftDeleted=true. Both original and restored mounts were unmounted successfully before deleting the VM and restore resource group. Remaining original disks, NIC, public IP, NSG and VNet were removed. The Lab 28 restore point collection in **AzureBackupRG_centralus_1** was deleted and the matching count reached zero.

The vault disappeared from the filtered active-vault list and appeared in Manage deleted vaults. Its listed deletion date was November 27 at 12:00:55 PM Central and its **scheduled purge time was December 11 at 11:44:52 AM Central**. These are captured portal fields; permanent purge remains unverified. The portal stated no additional cost for the default 14-day soft-delete retention period. That statement does not make the original deployment or operational snapshots free.

Finally, `rg-mrtg-lab28-backup` and `rg-mrtg-lab28-restore` each returned exists=false; the active-resource name search for lab28 was empty. Shared NetworkWatcherRG, AzureBackupRG_centralus_1 and provider registration were retained. Cloud Shell key-file removal, a whole-subscription inventory audit and budget revalidation were not captured.

| November 28 cost view | Posted USD |
|---|---:|
| Actual total for both lab groups | 1.49 |
| Virtual Machines | 1.21 |
| Storage | 0.11 |
| Backup | 0.11 |
| Virtual Network | 0.07 |
| Bandwidth | <0.01 |

The November 2026 accumulated-cost view filters both disposable groups. Rounded service lines need not sum exactly to the displayed total. **AzureBackupRG_centralus_1 is outside the filter**, so shared-group snapshot charges are not reconciled into a complete lab total. Final billing, credit application and cash spend remain unverified; daily graph buckets do not establish post-cleanup runtime. See the [cost ledger](../../docs/cost-ledger.md).

## Evidence and limits

The [gallery](screenshots/README.md) publishes **30 reviewed screenshots** from the supplied ZIP, covering preflight through restored hashes, cleanup, retained deletion state and the dated cost review. [SHA256SUMS.txt](SHA256SUMS.txt) records the published image bytes. The vault-properties image is the author-supplied redacted replacement. No original script export was supplied.

All business records and the access.csv identity are synthetic. The CSV demonstrates recovered file content, not a real identity or role assignment. Evidence supports recovery of these three files from a filesystem-consistent Azure Backup recovery point. It does not establish full-system recovery, application consistency, cross-region recovery, production backup assurance or regulatory compliance. The restored disks, workload and staging account were temporary and removed; the soft-deleted vault remains a documented retention exception pending scheduled purge.

![All three restored files match their original SHA-256 hashes](screenshots/lab28-restored-files-hash-validation.png)

[← Lab 27](../lab-27-network-incident-response/README.md) · [All labs](../../docs/progress.md) · [Lab 29 →](../lab-29-regional-recovery-exercise/README.md)
