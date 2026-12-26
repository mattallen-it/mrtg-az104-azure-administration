# Lab 28 — Evidence gallery

[Lab results](../README.md) · [Portfolio](../../../README.md) · [All labs](../../../docs/progress.md) · [Cost ledger](../../../docs/cost-ledger.md)

[Screenshot checksums](../SHA256SUMS.txt)

**30 published screenshots.**

## Screenshot index

| Screenshot | Observation and scope |
|---|---|
| [lab28-preflight-subscription-backup-quota.png](lab28-preflight-subscription-backup-quota.png) | Subscription, provider and quota preflight |
| [lab28-provider-group-and-sku.png](lab28-provider-group-and-sku.png) | Provider registration, resource group and VM SKU |
| [lab28-vault-storage-and-soft-delete.png](lab28-vault-storage-and-soft-delete.png) | Vault LRS storage and AlwaysON soft-delete configuration |
| [lab28-source-vm-and-data-disk.png](lab28-source-vm-and-data-disk.png) | Source VM and attached data disk |
| [lab28-data-disk-identification.png](lab28-data-disk-identification.png) | Guest disk identification by Azure LUN |
| [lab28-data-disk-and-fixture-setup.png](lab28-data-disk-and-fixture-setup.png) | Guarded formatting and synthetic fixture creation |
| [lab28-synthetic-files-and-baseline-hashes.png](lab28-synthetic-files-and-baseline-hashes.png) | Mounted filesystem and original SHA-256 baseline |
| [lab28-backup-protection-enabled.png](lab28-backup-protection-enabled.png) | VM backup protection enabled |
| [lab28-backup-policy-and-configure-job.png](lab28-backup-policy-and-configure-job.png) | Daily policy and completed configuration job |
| [lab28-initial-backup-started.png](lab28-initial-backup-started.png) | On-demand backup started with seven-day retention request |
| [lab28-backup-jobs-completed.png](lab28-backup-jobs-completed.png) | Both backup jobs completed |
| [lab28-recovery-points-available.png](lab28-recovery-points-available.png) | Two filesystem-consistent recovery points |
| [lab28-data-loss-and-hash-mismatch.png](lab28-data-loss-and-hash-mismatch.png) | Controlled deletion, overwrite and expected hash failures |
| [lab28-restore-disks-configuration.png](lab28-restore-disks-configuration.png) | Restore disks configuration from the earlier recovery point |
| [lab28-restore-staging-storage.png](lab28-restore-staging-storage.png) | Standard LRS staging storage configuration |
| [lab28-restore-job-completed.png](lab28-restore-job-completed.png) | Backup-service restore job completed |
| [lab28-restored-disk-inventory.png](lab28-restored-disk-inventory.png) | Restored OS and data disks provisioned |
| [lab28-restored-data-disk-attached.png](lab28-restored-data-disk-attached.png) | Restored data disk attached at LUN 1 |
| [lab28-restored-files-hash-validation.png](lab28-restored-files-hash-validation.png) | Read-only restored mount and all three original hashes matched |
| [lab28-stop-backup-delete-data-job.png](lab28-stop-backup-delete-data-job.png) | Protection stopped and DeleteBackupData job completed |
| [lab28-backup-soft-delete-state.png](lab28-backup-soft-delete-state.png) | Backup item remained soft-deleted with protection stopped |
| [lab28-data-disks-unmounted.png](lab28-data-disks-unmounted.png) | Original and restored filesystems unmounted |
| [lab28-vm-restore-group-cleanup-and-remaining-resources.png](lab28-vm-restore-group-cleanup-and-remaining-resources.png) | VM and restore group deleted; remaining resources inventoried |
| [lab28-workload-cleanup-vault-and-snapshot-inventory.png](lab28-workload-cleanup-vault-and-snapshot-inventory.png) | Workload resources removed; shared backup snapshot identified |
| [lab28-backup-snapshot-cleanup.png](lab28-backup-snapshot-cleanup.png) | Lab-specific restore point collection count reached zero |
| [lab28-vault-soft-delete-review.png](lab28-vault-soft-delete-review.png) | Portal vault deletion and retention review |
| [lab28-vault-removed-from-active-list.png](lab28-vault-removed-from-active-list.png) | Vault absent from filtered active list |
| [lab28-vault-soft-deleted-retention.png](lab28-vault-soft-deleted-retention.png) | Deleted vault listed with scheduled December 11 purge |
| [lab28-final-active-resource-cleanup.png](lab28-final-active-resource-cleanup.png) | Both lab groups absent and lab28 name search empty |
| [lab28-cost-review-2026-11-28.png](lab28-cost-review-2026-11-28.png) | November 28 posted cost review for both lab groups |

## Capture notes

Screenshots are historical observations from November 26–28, 2026. The vault-properties image uses the author-supplied replacement with both subscription ID occurrences masked. Published PNG bytes match the supplied files.

### 01 — Subscription, provider and quota preflight

![Subscription, provider and quota preflight](lab28-preflight-subscription-backup-quota.png)

### 02 — Provider registration, resource group and VM SKU

![Provider registration, resource group and VM SKU](lab28-provider-group-and-sku.png)

### 03 — Vault LRS storage and AlwaysON soft-delete configuration

![Vault LRS storage and AlwaysON soft-delete configuration](lab28-vault-storage-and-soft-delete.png)

### 04 — Source VM and attached data disk

![Source VM and attached data disk](lab28-source-vm-and-data-disk.png)

### 05 — Guest disk identification by Azure LUN

![Guest disk identification by Azure LUN](lab28-data-disk-identification.png)

### 06 — Guarded formatting and synthetic fixture creation

![Guarded formatting and synthetic fixture creation](lab28-data-disk-and-fixture-setup.png)

### 07 — Mounted filesystem and original SHA-256 baseline

![Mounted filesystem and original SHA-256 baseline](lab28-synthetic-files-and-baseline-hashes.png)

### 08 — VM backup protection enabled

![VM backup protection enabled](lab28-backup-protection-enabled.png)

### 09 — Daily policy and completed configuration job

![Daily policy and completed configuration job](lab28-backup-policy-and-configure-job.png)

### 10 — On-demand backup started with seven-day retention request

![On-demand backup started with seven-day retention request](lab28-initial-backup-started.png)

### 11 — Both backup jobs completed

![Both backup jobs completed](lab28-backup-jobs-completed.png)

### 12 — Two filesystem-consistent recovery points

![Two filesystem-consistent recovery points](lab28-recovery-points-available.png)

### 13 — Controlled deletion, overwrite and expected hash failures

![Controlled deletion, overwrite and expected hash failures](lab28-data-loss-and-hash-mismatch.png)

### 14 — Restore disks configuration from the earlier recovery point

![Restore disks configuration from the earlier recovery point](lab28-restore-disks-configuration.png)

### 15 — Standard LRS staging storage configuration

![Standard LRS staging storage configuration](lab28-restore-staging-storage.png)

### 16 — Backup-service restore job completed

![Backup-service restore job completed](lab28-restore-job-completed.png)

### 17 — Restored OS and data disks provisioned

![Restored OS and data disks provisioned](lab28-restored-disk-inventory.png)

### 18 — Restored data disk attached at LUN 1

![Restored data disk attached at LUN 1](lab28-restored-data-disk-attached.png)

### 19 — Read-only restored mount and all three original hashes matched

![Read-only restored mount and all three original hashes matched](lab28-restored-files-hash-validation.png)

### 20 — Protection stopped and DeleteBackupData job completed

![Protection stopped and DeleteBackupData job completed](lab28-stop-backup-delete-data-job.png)

### 21 — Backup item remained soft-deleted with protection stopped

![Backup item remained soft-deleted with protection stopped](lab28-backup-soft-delete-state.png)

### 22 — Original and restored filesystems unmounted

![Original and restored filesystems unmounted](lab28-data-disks-unmounted.png)

### 23 — VM and restore group deleted; remaining resources inventoried

![VM and restore group deleted; remaining resources inventoried](lab28-vm-restore-group-cleanup-and-remaining-resources.png)

### 24 — Workload resources removed; shared backup snapshot identified

![Workload resources removed; shared backup snapshot identified](lab28-workload-cleanup-vault-and-snapshot-inventory.png)

### 25 — Lab-specific restore point collection count reached zero

![Lab-specific restore point collection count reached zero](lab28-backup-snapshot-cleanup.png)

### 26 — Portal vault deletion and retention review

![Portal vault deletion and retention review](lab28-vault-soft-delete-review.png)

### 27 — Vault absent from filtered active list

![Vault absent from filtered active list](lab28-vault-removed-from-active-list.png)

### 28 — Deleted vault listed with scheduled December 11 purge

![Deleted vault listed with scheduled December 11 purge](lab28-vault-soft-deleted-retention.png)

### 29 — Both lab groups absent and lab28 name search empty

![Both lab groups absent and lab28 name search empty](lab28-final-active-resource-cleanup.png)

### 30 — November 28 posted cost review for both lab groups

![November 28 posted cost review for both lab groups](lab28-cost-review-2026-11-28.png)
