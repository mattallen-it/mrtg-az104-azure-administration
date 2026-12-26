# Lab 36 — Inventory, cost and administration with two shells

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Identity and governance  
**Builds on:** Labs 01, 07, 18  
**Cost mode:** A  
**Timebox:** 60-90 minutes

## MRTG request

MRTG needs a repeatable end-of-session report that finds lab resources, missing tags and possible continuing charges.

## Prerequisites

Existing personal subscription; Azure CLI and Az PowerShell in a supported local or Cloud Shell environment; inspect any shell storage dependency.

## Tasks

1. Inspect and explicitly select the intended tenant/subscription in both shells. Export the same resource inventory in CLI and PowerShell.
2. Create one empty tagged test group. Report resources with missing Lab or DeleteAfter metadata, using a deliberately incomplete test group as a known case.
3. Add queries for VM allocation state, disks, public IPs, App Service plans, registries, private endpoints, monitoring and retained backup items. Empty results need scope verification.
4. Inspect the actual budget, posted costs and available Advisor recommendations. Reconcile dated cost snapshots without adding the same usage twice.
5. Write a short cleanup candidate report for human review. Validate against known present/absent objects; keep this first script read-only.

## Controlled fault

A report runs successfully against the wrong subscription or misses an untagged resource. Add an explicit context check and a subscription-wide inventory comparison.

## Completion evidence

Matching CLI/PowerShell scope, detected missing tag, known-object checks, saved report and a ledger entry separating posted usage, credits and cash paid.

## Knowledge check

- What can keep charging after VM deallocation?
- Why is a budget not a spending stop?
- Why is a DeleteAfter tag insufficient without an executor?

## Cleanup and cost

Delete the empty test groups. Review generated local files for identifiers. Do not create automatic deletion or delete shared monitoring from a tag match alone.

## Official implementation companions

[Azure budgets](https://learn.microsoft.com/en-us/azure/cost-management-billing/costs/tutorial-acm-create-budgets)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 35](../lab-35-moves-locks-and-inherited-permissions/README.md) · [All labs](../../docs/progress.md) · [Lab 37 →](../lab-37-prove-a-sas-was-revoked/README.md)
