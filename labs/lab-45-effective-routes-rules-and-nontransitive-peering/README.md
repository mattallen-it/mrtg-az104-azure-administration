# Lab 45 — Effective routes, rules and nontransitive peering

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Networking  
**Builds on:** Labs 09, 10, 27  
**Cost mode:** B  
**Timebox:** 75-90 minutes

## MRTG request

A third MRTG network has been peered to a hub, but an administrator assumes every spoke can now reach every other spoke.

## Prerequisites

Three small VNets, two disposable endpoints, explicit address plan and approved management/bootstrap egress. Avoid an NVA, VPN gateway or firewall deployment for this exercise.

## Tasks

1. Create A-B and B-C peerings and predict A-C reachability before testing. Inspect peering state in both directions.
2. Compare effective routes and rules on the endpoint NICs. Demonstrate that peering alone does not create transitive A-C connectivity.
3. For this small lab, add a direct A-C peering as the explicit fix and verify the intended private request.
4. Apply a more-specific drop route or one targeted NSG deny, one at a time. Predict the winning route/rule, test, then remove the fault.
5. Explain when a real organization would deliberately route through a hub appliance instead, including forwarding/return-path requirements. Keep that architecture design-only here.

## Controlled fault

A connected peering status is treated as end-to-end proof. Trace the destination prefix, next hop, security rule and return path.

## Completion evidence

Topology, initial A-C failure, route/rule evidence, explicit fix and final private traffic. Show that unrelated traffic remains unaffected.

## Knowledge check

- What does nontransitive peering mean?
- Why can a more-specific route change the selected next hop?
- Why must subnet and NIC security rules both permit the path?

## Cleanup and cost

Delete peerings, endpoints, lab routes/rules and groups; inspect public IPs or explicit outbound services used only for bootstrap.

## Official implementation companions

[Virtual network peering](https://learn.microsoft.com/en-us/azure/virtual-network/virtual-network-peering-overview)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 44](../lab-44-app-service-outbound-access-and-recoverable-configuration/README.md) · [All labs](../../docs/progress.md) · [Lab 46 →](../lab-46-healthy-probe-broken-application/README.md)
