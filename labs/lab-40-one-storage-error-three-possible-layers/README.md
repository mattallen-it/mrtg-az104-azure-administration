# Lab 40 — One storage error, three possible layers

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Storage and networking  
**Builds on:** Labs 12, 17, 31  
**Cost mode:** B  
**Timebox:** 75-90 minutes

## MRTG request

An MRTG worker reports an inaccessible document. Identify whether the fault is name resolution, network access or data authorization.

## Prerequisites

Disposable worker with managed identity, one Blob account/private endpoint and zone, restricted public access; scoped data roles and a positive baseline.

## Tasks

1. Record the expected name, private destination, route, identity and allowed operation. Verify a private authenticated read and a denied write.
2. Remove only the lab DNS zone link or introduce a wrong private record, capture resolution/connection behavior, then restore it.
3. Introduce one targeted network restriction, record timeout or service error details, restore it, then remove only the test data role for a separate authorization failure.
4. Compare failure fingerprints using DNS output, connectivity tests, HTTP/storage codes and available data-plane logs.
5. Explain the service-endpoint alternative: it secures a service public endpoint to selected networks; it does not create the private IP used in this design.

## Controlled fault

A familiar 403 leads to an incorrect RBAC diagnosis. Use name, network and identity evidence before changing permissions.

## Completion evidence

Three isolated fault/recovery timelines, final private read, restricted-operation denial and a concise decision tree tied to actual observations.

## Knowledge check

- Why can the same application symptom arise at different layers?
- What must DNS resolve for this private path?
- Why does a private endpoint not by itself turn off public access?

## Cleanup and cost

Remove the disposable group and separately inspect role assignments, DNS links and any shared-zone records. Retain only confirmed shared dependencies.

## Official implementation companions

[Troubleshoot Azure RBAC](https://learn.microsoft.com/en-us/azure/role-based-access-control/troubleshooting) | [Microsoft AZ-104 implementation labs](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 39](../lab-39-azure-files-find-the-failed-permission-gate/README.md) · [All labs](../../docs/progress.md) · [Lab 41 →](../lab-41-repair-configuration-drift-with-bicep/README.md)
