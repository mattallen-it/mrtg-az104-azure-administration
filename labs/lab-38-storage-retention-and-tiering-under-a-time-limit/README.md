# Lab 38 — Storage retention and tiering under a time limit

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Storage  
**Builds on:** Labs 15, 17  
**Cost mode:** B/C  
**Timebox:** 60-90 minutes plus optional later observation

## MRTG request

MRTG wants cheaper storage while preserving the ability to recover an overwritten document.

## Prerequisites

Small synthetic dataset, supported Blob account, versioning/soft-delete permissions and a reviewed retention/tiering cost estimate.

## Tasks

1. Write a retention decision table: current blob, previous version, deleted blob and container. Choose compatible protection settings and record their scope.
2. Upload a baseline, save its checksum, overwrite it, then restore the original bytes and verify the checksum.
3. Manually move a disposable blob to an appropriate online tier and inspect the resulting property. Review retrieval and early-deletion charges before doing so.
4. Create a narrow lifecycle rule and export it. If observing automation, keep only the minimal storage until a scheduled follow-up; otherwise mark the automated transition unobserved.
5. Explain redundancy versus replication versus backup. Do not add archive rehydration or a live regional account failover just to expand this lab.

## Controlled fault

A lifecycle prefix excludes the intended blob or a protection scope is mistaken for another. Identify the configuration error and correct it without claiming immediate rule execution.

## Completion evidence

Matching recovery checksum, tier property, exported rule, targeted-object check and separate labels for manual action, configured automation and observed automation.

## Knowledge check

- Why is manual tier change not proof of lifecycle execution?
- Which cost can occur when cold data is deleted early?
- Why is replication alone insufficient protection from every deletion?

## Cleanup and cost

Remove lab data, versions and account when finished, or record a dated minimal-storage follow-up and its estimated residual cost. No VM remains running for a lifecycle wait.

## Official implementation companions

[Blob lifecycle management](https://learn.microsoft.com/en-us/azure/storage/blobs/lifecycle-management-overview)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 37](../lab-37-prove-a-sas-was-revoked/README.md) · [All labs](../../docs/progress.md) · [Lab 39 →](../lab-39-azure-files-find-the-failed-permission-gate/README.md)
