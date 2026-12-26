# Lab 39 — Azure Files: find the failed permission gate

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Storage  
**Builds on:** Labs 16  
**Cost mode:** C  
**Timebox:** Two 60-90 minute sessions if the AD bridge must be rebuilt

## MRTG request

A Finance user can authenticate to a file share but cannot create a file. Distinguish authentication, share authorization, folder ACLs and the network path.

## Prerequisites

Existing licensed local AD DS/client environment and the documented Lab 16 registration/private access path. No Entra synchronization or new paid user license is assumed.

## Tasks

1. Rebuild only the minimum Lab 16 dependencies from its saved procedure; verify DNS, TCP 445 reachability and the intended domain identity.
2. Document that the existing path uses default share permission plus Windows folder ACLs, rather than department-specific cloud share RBAC.
3. Create a synthetic Finance folder with known read/write ACLs and an HR boundary. Verify Finance write and cross-department denial.
4. Reduce the disposable share default permission to read, reconnect the test session, and observe the write result even though the folder ACL allows it. Restore the share permission and retest.
5. Separately remove a test folder write grant and diagnose the ACL failure. Compare both failures using a table rather than widening both gates.

## Controlled fault

Share-level Reader blocks a write that the folder ACL allows; then a separate folder ACL blocks a write with share-level Contributor. Restore each in isolation.

## Completion evidence

Network/authentication baseline, both gate states, allowed/denied writes, cross-department denial and a corrected final matrix.

## Knowledge check

- What evidence proves authentication but not write authorization?
- Why are cloud share role assignments a different identity prerequisite?
- Why can an account-key mount invalidate an identity-permission test?

## Cleanup and cost

Remove only temporary AD users/groups/storage registration, share/ACL objects and paid Azure networking from this rebuild. Preserve domain controllers and the documented shared lab foundation.

## Official implementation companions

[Azure Files share permissions](https://learn.microsoft.com/en-us/azure/storage/files/storage-files-identity-assign-share-level-permissions)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 38](../lab-38-storage-retention-and-tiering-under-a-time-limit/README.md) · [All labs](../../docs/progress.md) · [Lab 40 →](../lab-40-one-storage-error-three-possible-layers/README.md)
