# Lab 34 — From policy findings to remediation

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Identity and governance  
**Builds on:** Labs 05, 18  
**Cost mode:** A/B  
**Timebox:** 75-90 minutes

## MRTG request

MRTG wants missing cost tags repaired on existing resources and blocked on future requests where appropriate.

## Prerequisites

Disposable resource group, a low-cost taggable resource, policy assignment permissions, and permission to grant the assignment identity its required narrow role.

## Tasks

1. Create a resource with one missing tag and inspect an audit policy result. Record evaluation timing.
2. Test a narrowly scoped deny policy against a noncompliant create/update request and verify a compliant request passes.
3. Use a suitable built-in modify policy, inspect its managed identity and required permissions, then run remediation against an existing lab resource.
4. Compare the resource state before/after the remediation job and check compliance again. Export the assignment parameters and remove the experiment before proceeding.

## Controlled fault

Omit the remediation identity role in a CLI-based setup, or deliberately target the wrong test scope. Inspect the error and correct that one dependency.

## Completion evidence

Audit finding, blocked request, successful compliant request, remediation job and actual changed tag. A green assignment page alone does not prove existing resources were repaired.

## Knowledge check

- What does deny do to a resource that already exists?
- Whose identity performs remediation?
- How do policy, RBAC and locks answer different questions?

## Cleanup and cost

Remove only lab policy assignments, remediation artifacts and related role assignments, then delete the disposable resource. Check for assignment identities and role leftovers.

## Official implementation companions

[Remediate Azure Policy resources](https://learn.microsoft.com/en-us/azure/governance/policy/how-to/remediate-resources)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 33](../lab-33-why-does-this-identity-have-access/README.md) · [All labs](../../docs/progress.md) · [Lab 35 →](../lab-35-moves-locks-and-inherited-permissions/README.md)
