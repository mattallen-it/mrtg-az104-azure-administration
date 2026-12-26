# Lab 43 — Container identity, revisions and scaling

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Compute  
**Builds on:** Labs 22  
**Cost mode:** B  
**Timebox:** 75-90 minutes

## MRTG request

A new MRTG container revision cannot start. Determine whether image access, runtime configuration or ingress is responsible, then release a working revision.

## Prerequisites

Disposable ACR and Container App environment; a small known image; managed identity and supported registry permission model. Use the existing non-ABAC AcrPull path unless deliberately redesigning it.

## Tasks

1. Publish or reuse a tiny authorized image, record its digest and deploy a working revision using managed identity with registry admin credentials disabled.
2. Remove only the test pull assignment and request a fresh revision/uncached image pull. Observe an actual pull result; a running cached container is not proof of current registry access.
3. Restore the narrow role, introduce a wrong target port separately, then diagnose and repair ingress.
4. Set supported replica minimum/maximum and resource sizing, inspect the active revision and route traffic to the known good release.
5. Observe a scaling event if the trigger/timebox permits. Otherwise record scaling as configured, not observed. Compare the earlier ACI deployment and its resource-sizing model.

## Controlled fault

An image-pull failure and a wrong-port failure look similar from the browser. Use revision events and runtime logs to distinguish them.

## Completion evidence

Image digest, registry auth mode, fresh-pull failure/recovery or explicit cache limit, ingress failure/recovery and revision/scaling state.

## Knowledge check

- Why does removing AcrPull not necessarily stop a running container?
- Which port does ingress forward to?
- What evidence proves scaling happened rather than merely being configured?

## Cleanup and cost

Delete registry, app, environment, workspace and any independent identity/role artifacts created for the lab. Do not leave an empty registry as a presumed free resource.

## Official implementation companions

[Microsoft AZ-104 implementation labs](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 42](../lab-42-vm-deployment-encryption-and-boot-recovery/README.md) · [All labs](../../docs/progress.md) · [Lab 44 →](../lab-44-app-service-outbound-access-and-recoverable-configuration/README.md)
