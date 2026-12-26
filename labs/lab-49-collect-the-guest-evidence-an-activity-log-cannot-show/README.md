# Lab 49 — Collect the guest evidence an activity log cannot show

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Monitoring  
**Builds on:** Labs 25, 26, 27  
**Cost mode:** B  
**Timebox:** Two 60-90 minute sessions

## MRTG request

The Azure control plane reports a running VM, but MRTG cannot tell whether the guest service failed. Collect the missing evidence.

## Prerequisites

Disposable Linux VM, minimal workspace, Azure Monitor Agent and supported data collection rule/association; approved ingestion and retention settings.

## Tasks

1. Compare platform metrics, Activity Log, resource logs and guest telemetry. Write one incident question for each source.
2. Configure a minimal agent/DCR pipeline for a known guest event and a supported performance source; read back both the rule and association.
3. Generate a unique synthetic log marker and verify it reaches the expected table in the intended time window. Add supported VM Insights collection only after reviewing cost.
4. Break the association or target the wrong workspace for one controlled gap, then restore and generate a new marker. An installed agent alone is not a complete pipeline.
5. Create one relevant alert to your own address, test notification and recovery; compare VM, storage and network Insights using suitable collected evidence or explicitly labeled inspection.

## Controlled fault

A query returns no rows because the source never reached this workspace. Trace event generation, agent, rule, association, destination and time range.

## Completion evidence

Actual marker event, relevant metric/log sample, DCR/association state, missing-data recovery and notification evidence. Distinguish VM Insights from the Activity Log exercise.

## Knowledge check

- What can the Activity Log miss inside Linux?
- How can an agent be healthy while the selected table remains empty?
- Why is a collection gap different from proof that nothing happened?

## Cleanup and cost

Remove alert rules/action groups, agent associations, DCRs, extensions/workloads and workspace created for the lab. Record any retained data/soft deletion and continuing charges.

## Official implementation companions

[VM monitoring and collection](https://learn.microsoft.com/en-us/azure/virtual-machines/monitor-vm)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 48](../lab-48-close-the-private-administrator-entry-gap/README.md) · [All labs](../../docs/progress.md) · [Lab 50 →](../lab-50-choose-the-right-vault-and-verify-the-restore/README.md)
