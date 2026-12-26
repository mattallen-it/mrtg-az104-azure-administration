# Lab 51 — Independent operations incident exercise

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Integrated administration  
**Builds on:** Labs 31, 32, selected 33-50  
**Cost mode:** B  
**Timebox:** Two 60-90 minute sessions

## MRTG request

You are the on-call MRTG administrator. Rebuild a minimal approved workload, then restore service across several unfamiliar failure combinations.

## Prerequisites

Sanitized templates, access matrix, documented remaining allowance, synthetic proof data and the preceding lab records. Choose one compute option only.

## Tasks

1. Start with a request and acceptance criteria rather than a walkthrough. Deploy a minimal identity/network/data/compute environment with necessary telemetry.
2. Prove a normal read, denied unauthorized action and a recovery baseline. Preserve hashes and intended configuration before faults.
3. Use three variants: stale direct access, wrong DNS or effective rule, and missing/overwritten data. Vary scope/path from prior labs; diagnose one fault before revealing the next.
4. Write the ticket timeline: symptom, hypothesis, evidence, narrow correction, retest and business consequence. Rebuild one component from source if repair would otherwise be manual guesswork.
5. Give a five-minute handover: architecture, authorization, detection, recovery, cost and limits. If self-injecting faults, label the exercise self-administered rather than claiming a blind assessment.

## Controlled fault

A familiar symptom has a different root cause than the earlier lab. Broad access grants or blanket firewall changes fail the exercise acceptance criteria.

## Completion evidence

Independent deployment record, three diagnosis/recovery timelines, allowed/denied tests, matching recovered checksum, handover and verified cleanup.

## Knowledge check

- Which evidence ruled out your first hypothesis?
- Which correction restored service with the smallest scope?
- What would another administrator need to reproduce your result?

## Cleanup and cost

Remove all disposable workload resources and external identities/roles/diagnostics. Update the cost ledger and list every retained item by owner and purpose.

## Official implementation companions

[Existing MRTG Azure administration series](https://github.com/mattallen-it/mrtg-az104-azure-administration) | [Microsoft AZ-104 implementation labs](https://microsoftlearning.github.io/AZ-104-MicrosoftAzureAdministrator/)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 50](../lab-50-choose-the-right-vault-and-verify-the-restore/README.md) · [All labs](../../docs/progress.md) · [Lab 52 →](../lab-52-readiness-review-and-targeted-repeat-plan/README.md)
