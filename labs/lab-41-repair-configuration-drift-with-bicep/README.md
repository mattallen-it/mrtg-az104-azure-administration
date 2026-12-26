# Lab 41 — Repair configuration drift with Bicep

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Compute and deployment  
**Builds on:** Labs 18, 31  
**Cost mode:** B  
**Timebox:** 75-90 minutes

## MRTG request

A portal change has made the MRTG deployment differ from its reviewed source. Identify drift, preserve an intentional change and undo an accidental one.

## Prerequisites

A sanitized copy of the Lab 18/31 Bicep sources, separate disposable group and current Bicep/CLI. Keep the original evidence unchanged.

## Tasks

1. Deploy a small network/storage baseline with explicit parameters and inspect what-if output.
2. Make one accidental portal tag/rule change and one intentional setting change. Predict the differences before running another what-if.
3. Export ARM, decompile a copy to Bicep, and inspect generated values, dependencies, unsupported details and potential sensitive settings.
4. Update the maintained source for the intentional change only; review what-if and redeploy to correct the accidental drift.
5. Delete and independently rebuild the disposable baseline. Compare intended properties and file integrity; generated resource IDs need not match.

## Controlled fault

An exported template is assumed to be complete, reusable source. Find a hard-coded environment reference or omitted dependency and correct it before deployment.

## Completion evidence

Before/after change plan, reviewed source diff, successful deployment, no unexpected remaining drift and rebuild property comparison.

## Knowledge check

- Why does what-if need human review?
- Why can exported ARM require cleanup after decompilation?
- Which deployment results should match across rebuilds, and which may change?

## Cleanup and cost

Remove the disposable group and inspect role/identity leftovers. Keep sanitized source, parameter examples and validation results; exclude raw state exports containing identifiers or secrets.

## Official implementation companions

[ARM-to-Bicep decompilation](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/decompile)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 40](../lab-40-one-storage-error-three-possible-layers/README.md) · [All labs](../../docs/progress.md) · [Lab 42 →](../lab-42-vm-deployment-encryption-and-boot-recovery/README.md)
