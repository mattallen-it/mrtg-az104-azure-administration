# Lab 47 — DNS records, zone links and delegation

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Networking  
**Builds on:** Labs 11, 12  
**Cost mode:** B  
**Timebox:** 60-90 minutes

## MRTG request

An MRTG application name points to yesterday's environment. Repair the record and prove which resolver and zone answered.

## Prerequisites

Disposable private zone/VNet link and test client. Public-zone exercise uses an isolated zone and no real external users; changing registrar delegation requires an existing domain you control.

## Tasks

1. Create a private application A record and alias-style CNAME where appropriate. Query using the intended linked client and record the returned address/TTL.
2. Change the A record to an intentionally unused lab address. Compare DNS success with application connectivity failure and then restore the correct record.
3. Remove the VNet link for a separate resolution test; restore it and handle client caching explicitly.
4. Create a disposable public DNS zone/record and query an assigned authoritative server directly. Explain why that does not prove registrar delegation or worldwide recursive resolution.
5. Compare private zone links, public NS delegation and custom DNS forwarding. Do not deploy a paid DNS Private Resolver merely to illustrate forwarding.

## Controlled fault

The record is corrected, but the client cache or an unlinked zone preserves the symptom. Identify the resolver path and retest at the correct layer.

## Completion evidence

Resolver identity, private/public zone scope, record/TTL output, wrong-answer/link fault and repaired result. Mark registrar delegation untested unless actually performed.

## Knowledge check

- What does an authoritative-server query prove?
- What changes when a private zone is linked to a VNet?
- Why can a resolved name still lead to a failed application request?

## Cleanup and cost

Delete disposable zones, links, client and any lab-specific public records. If an owned-domain test was used, remove only its explicit test record/delegation.

## Official implementation companions

[Microsoft AZ-104 implementation labs](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 46](../lab-46-healthy-probe-broken-application/README.md) · [All labs](../../docs/progress.md) · [Lab 48 →](../lab-48-close-the-private-administrator-entry-gap/README.md)
