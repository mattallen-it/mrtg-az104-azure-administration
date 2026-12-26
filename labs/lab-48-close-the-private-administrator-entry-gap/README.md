# Lab 48 — Close the private administrator-entry gap

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Networking  
**Builds on:** Labs 12, 19  
**Cost mode:** B/C  
**Timebox:** 60-90 minutes

## MRTG request

MRTG needs a repeatable private SSH entry procedure. Revisit the unresolved Lab 19 session without overwriting its historical result.

## Prerequisites

Disposable Linux VM, verified credentials, supported region/SKU and Bastion eligibility. Prefer Developer when suitable; inspect a paid tier estimate before choosing it.

## Tasks

1. Read the prior Lab 19 failure and list the unknowns. Establish the VM guest service is healthy through an independent supported management path.
2. Inspect Bastion deployment, VM network, effective rules, permissions and current Developer limitations before opening a session.
3. Connect through Bastion to the VM private IP and execute a harmless command. Record successful session entry separately from deployment success.
4. Where supported by the chosen topology, remove the VM public IP and retest private entry. Test an intentional incorrect guest credential separately without weakening the network.
5. Write a handover procedure with prerequisite checks, expected error distinctions and rollback. If blocked by availability/cost, preserve the exact blocker and keep this gap open.

## Controlled fault

A deployed Bastion resource is counted as a completed connection. Require the actual guest command and use the error layer to guide repair.

## Completion evidence

Guest session output, private target address, VM public-IP state, chosen SKU, allowed entry and credential failure. No private key or password in evidence.

## Knowledge check

- What is the difference between Bastion provisioning and successful session entry?
- Which network paths must permit guest access?
- What can Run Command establish without proving an interactive SSH session?

## Cleanup and cost

Delete the disposable Bastion and its paid dependencies, VM/disks/IPs and temporary credentials. Do not retain a paid Bastion between sessions.

## Official implementation companions

[Bastion deployment and Developer option](https://learn.microsoft.com/en-us/azure/bastion/quickstart-host-portal)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 47](../lab-47-dns-records-zone-links-and-delegation/README.md) · [All labs](../../docs/progress.md) · [Lab 49 →](../lab-49-collect-the-guest-evidence-an-activity-log-cannot-show/README.md)
