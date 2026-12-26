# Lab 42 — VM deployment, encryption and boot recovery

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Compute  
**Builds on:** Labs 19, 20, 21  
**Cost mode:** B/C  
**Timebox:** Two 60-90 minute sessions

## MRTG request

An MRTG Linux VM must use an appropriate host-encryption configuration and survive a controlled guest startup problem.

## Prerequisites

Disposable supported Linux VM/SKU, current host-encryption prerequisites, quotas, boot diagnostics and an independent management path. No new encryption key service is required.

## Tasks

1. Check supported size/region and any feature registration before deployment. Document platform disk encryption, encryption at host and guest encryption separately.
2. Enable encryption at host on a supported disposable VM and read back the VM security profile. Treat unsupported quota/SKU as a recorded practical gap.
3. Attach a tiny data disk, use a stable filesystem identifier and verify a proof file across a planned deallocation/resize/restart.
4. Introduce a safe application-service startup error with rollback prepared. Diagnose extension/Run Command output and boot/service logs; repair and reboot.
5. Compare availability set, availability zone and VMSS failure coverage from prior evidence; sketch a supported cross-subscription/region relocation plan without adding a second subscription.

## Controlled fault

An application startup service fails after reboot. Prove the VM is reachable and identify the guest service fault before changing NSGs.

## Completion evidence

Read-back encryption property, supported-SKU evidence, proof-file checksum, failed and repaired service status and successful post-reboot request.

## Knowledge check

- Does disk encryption alone establish encryption at host?
- What changes when a VM is deallocated rather than shut down inside Linux?
- Why is a healthy VM different from a healthy application?

## Cleanup and cost

Delete VM, disks, public IPs and diagnostics storage created for this lab. Keep only sanitized deployment settings and evidence.

## Official implementation companions

[VM encryption at host](https://learn.microsoft.com/en-us/azure/virtual-machines/linux/disks-enable-host-based-encryption-cli) | [Microsoft AZ-104 implementation labs](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 41](../lab-41-repair-configuration-drift-with-bicep/README.md) · [All labs](../../docs/progress.md) · [Lab 43 →](../lab-43-container-identity-revisions-and-scaling/README.md)
