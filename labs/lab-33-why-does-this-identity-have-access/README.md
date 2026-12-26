# Lab 33 — Why does this identity have access?

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Identity and governance  
**Builds on:** Labs 04, 14, 30  
**Cost mode:** B  
**Timebox:** 75-90 minutes

## MRTG request

An MRTG auditor can read a restricted document after their department membership was removed. Find the remaining authorization path and remove only the unwanted access.

## Prerequisites

One tiny disposable storage account, two containers, two cloud-only non-admin test users, assigned groups; permission to manage test identities and scoped role assignments.

## Tasks

1. Create an access matrix before deployment: auditor reads audit data, operator writes operations data, neither reads the other container.
2. Establish allowed and denied reads using explicit Entra authentication. Record the signed-in identity and requested operation; do not let a tool silently use account keys.
3. Add one deliberate direct assignment that bypasses a group boundary. Compare direct, group and inherited assignments at resource, group and subscription scope.
4. Remove the bypass, obtain a fresh session where applicable, and retest. Record propagation and any cached authorization rather than declaring immediate token invalidation.
5. Review cloud employee versus guest lifecycle, directory roles versus Azure roles, and the licensing gap for live SSPR. Exercise a guest only with another identity you own; SSPR stays design-only under this baseline.

## Controlled fault

Group removal appears successful, but a direct role still authorizes the read. Diagnose before adding any broader role.

## Completion evidence

A before/after authorization matrix, redacted assignment inventory, allowed read, cross-container denial, corrected retest and UTC timestamps.

## Knowledge check

- Why can resource management permission differ from document access?
- Which assignment survives removal from the department group?
- Why is a failed new sign-in different from proving every old token stopped working?

## Cleanup and cost

Remove lab role assignments, groups, users and storage. Inventory directory objects separately from the resource group. Preserve the administrator recovery account.

## Official implementation companions

[Troubleshoot Azure RBAC](https://learn.microsoft.com/en-us/azure/role-based-access-control/troubleshooting) | [SSPR licensing](https://learn.microsoft.com/en-us/entra/identity/authentication/concept-sspr-licensing)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 32](../lab-32-rebuild-review-and-exam-readiness/README.md) · [All labs](../../docs/progress.md) · [Lab 34 →](../lab-34-from-policy-findings-to-remediation/README.md)
