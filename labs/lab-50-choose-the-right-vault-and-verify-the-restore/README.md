# Lab 50 — Choose the right vault and verify the restore

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Monitoring and recovery  
**Builds on:** Labs 28, 29  
**Cost mode:** C  
**Timebox:** Two or more 60-90 minute sessions

## MRTG request

MRTG wants a second administrator to recover a small workload using a vault type and recovery point selected for that workload.

## Prerequisites

Reviewed Backup vault/Recovery Services support matrix, a small supported workload, required service identity roles and an acceptable retention/cleanup cost plan.

## Tasks

1. Review the actual Lab 28 retained-vault state and Lab 29 recovery evidence before deploying. Scheduled purge dates are not proof of completed purge.
2. Compare Recovery Services vault VM protection with Backup vault protection of a supported workload such as a managed data disk. Create only the missing practical path needed for learning.
3. Configure the minimum suitable policy, back up a proof file/data disk and record a completed recovery point and its consistency properties.
4. Delete/corrupt synthetic data and restore to a separate safe target. Mount safely, verify the original checksum and inspect job/alert/reporting evidence.
5. Use the existing live ASR record to explain replication, test failover isolation, cleanup, failback planning and application RTO/RPO measurement. A second live ASR estate is optional, not a default repeat.

## Controlled fault

A recovery job succeeds but the wrong point or disk was selected. Detect the mismatch using the saved proof file and choose the correct point.

## Completion evidence

Vault/workload choice, policy and role scope, completed point, restored checksum and jobs/reporting. Capture application timings separately from service job durations.

## Knowledge check

- Why are the two vault types not interchangeable for all workloads?
- Why does a successful job not prove the required data was recovered?
- Why is replication not the same as independent backup retention?

## Cleanup and cost

Remove protection through supported workflows, document soft-deleted/retained items, delete restore targets and verify active resources. Do not weaken shared immutability or retention just to speed cleanup.

## Official implementation companions

[Backup vault overview](https://learn.microsoft.com/en-us/azure/backup/backup-vault-overview)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 49](../lab-49-collect-the-guest-evidence-an-activity-log-cannot-show/README.md) · [All labs](../../docs/progress.md) · [Lab 51 →](../lab-51-independent-operations-incident-exercise/README.md)
