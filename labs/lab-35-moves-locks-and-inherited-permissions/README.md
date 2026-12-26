# Lab 35 — Moves, locks and inherited permissions

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Identity and governance  
**Builds on:** Labs 02, 04, 05, 20  
**Cost mode:** A/B  
**Timebox:** 60-90 minutes

## MRTG request

Move a small MRTG resource between two disposable groups without accidentally carrying the wrong access assumptions into its new scope.

## Prerequisites

Two resource groups; a resource type currently supporting a group move; test user, Reader-style scoped assignment and lock permissions. Start with a small storage account if supported.

## Tasks

1. Predict the test user access in source and destination groups. Map the management-group/subscription/group/resource hierarchy on paper.
2. Validate move support and dependencies, export the configuration and inspect role assignments at each relevant scope.
3. Demonstrate a CanNotDelete lock with a denied management-plane deletion. Separately verify whether an authorized data-plane operation is affected.
4. Remove only the temporary lock, perform the supported group move, and retest access under the destination inheritance.
5. Explain resource-group move, cross-subscription move and regional relocation separately. Cross-subscription/region cases remain design exercises unless prerequisites already exist.

## Controlled fault

An operator loses inherited access after a move. Identify the missing destination-scope assignment; do not fix it with subscription Owner.

## Completion evidence

Move validation/result, resource identity before/after, lock denial, destination access matrix and a short dependency note.

## Knowledge check

- Which inherited assignment changes when a resource changes group?
- Why is a resource-group move different from a regional rebuild?
- Does a management lock guarantee that blobs cannot be deleted?

## Cleanup and cost

Remove test locks and roles, then delete both disposable groups. Retain the real subscription and management hierarchy unchanged.

## Official implementation companions

[Troubleshoot Azure RBAC](https://learn.microsoft.com/en-us/azure/role-based-access-control/troubleshooting) | [Microsoft AZ-104 implementation labs](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 34](../lab-34-from-policy-findings-to-remediation/README.md) · [All labs](../../docs/progress.md) · [Lab 36 →](../lab-36-inventory-cost-and-administration-with-two-shells/README.md)
