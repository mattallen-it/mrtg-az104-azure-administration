# Lab 46 — Healthy probe, broken application

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Networking  
**Builds on:** Labs 11, 21  
**Cost mode:** B  
**Timebox:** 75-90 minutes

## MRTG request

The MRTG load balancer shows a healthy backend, but some client requests still fail. Evaluate what the probe actually tests.

## Prerequisites

Small internal Standard Load Balancer, two disposable application backends and a client; enough approved budget for three short-lived endpoints.

## Tasks

1. Serve distinct backend identifiers and a dedicated health path; establish private client traffic through the frontend.
2. Check probe protocol/port/path, backend membership and load-balancing rule. Sample several new connections rather than assuming equal round-robin output.
3. Break one application route while leaving a simplistic health endpoint healthy. Compare backend-local requests, probe result and frontend response.
4. Repair the app or improve readiness checks. Separately block only probe traffic using a carefully scoped test rule, then restore it.
5. Compare an internal versus public frontend and compatible public IP selection on paper. A public frontend is optional only when a specific untested objective justifies it.

## Controlled fault

A TCP or shallow HTTP probe stays healthy during an application failure. Do not report frontend success from probe status alone.

## Completion evidence

Probe definition/status, backend and frontend responses, isolated probe fault/recovery and final client success across the available backends.

## Knowledge check

- Which application failure can a TCP probe miss?
- Why does a healthy probe not prove all client flows are allowed?
- Why might repeated requests reuse one backend?

## Cleanup and cost

Remove the load balancer, backends, disks, client, diagnostic settings and any public IPs. Record whether the public frontend was built or only compared.

## Official implementation companions

[Load Balancer probe troubleshooting](https://learn.microsoft.com/en-us/troubleshoot/azure/load-balancer/load-balancer-troubleshoot-health-probe-status)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 45](../lab-45-effective-routes-rules-and-nontransitive-peering/README.md) · [All labs](../../docs/progress.md) · [Lab 47 →](../lab-47-dns-records-zone-links-and-delegation/README.md)
