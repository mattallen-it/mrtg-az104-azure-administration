# Lab 44 — App Service: outbound access and recoverable configuration

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Compute  
**Builds on:** Labs 23, 24  
**Cost mode:** C  
**Timebox:** Two 60-90 minute sessions

## MRTG request

An MRTG web app needs to read private data, restrict inbound access and recover from an incorrect application configuration.

## Prerequisites

Small supported App Service paid tier for selected features, separate integration/private-endpoint subnets if used, storage and managed identity. Price the plan before creating it.

## Tasks

1. Draw inbound client traffic and outbound app-to-storage traffic separately. Select only the service features needed for each direction.
2. Configure supported VNet integration for outbound private storage access and verify a managed-identity read. Test an inbound access restriction separately.
3. Inspect HTTPS-only behavior, minimum TLS setting and the default hostname certificate. Custom hostname/certificate binding is optional only with an existing domain you control and a supported tier.
4. On a supported backup tier/path, create a small backup, alter the synthetic app content/configuration, restore to a safe target and verify the actual recovered response.
5. Compare backup/restore with the release-slot rollback already completed in Lab 24; review scale-up versus scale-out without retaining extra instances.

## Controlled fault

Outbound integration is mistaken for inbound isolation, or the app loses a private dependency while its public homepage remains healthy. Diagnose the relevant direction.

## Completion evidence

Inbound allowed/denied tests, app-origin private data read, TLS setting and restored content/configuration. Mark custom DNS, backup or scaling portions untested if gated.

## Knowledge check

- Does VNet integration make an app private to inbound clients?
- Why is a release rollback different from recovering lost state?
- What does default-hostname HTTPS fail to prove about custom certificate binding?

## Cleanup and cost

Delete the App Service plan as well as apps/slots; inspect storage backups, endpoint, DNS, integration and telemetry leftovers. Retain a dated exception list if a tier/domain gate prevented testing.

## Official implementation companions

[App Service networking](https://learn.microsoft.com/en-us/azure/app-service/networking-features) | [App Service backup and restore](https://learn.microsoft.com/en-us/azure/app-service/manage-backup)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 43](../lab-43-container-identity-revisions-and-scaling/README.md) · [All labs](../../docs/progress.md) · [Lab 45 →](../lab-45-effective-routes-rules-and-nontransitive-peering/README.md)
