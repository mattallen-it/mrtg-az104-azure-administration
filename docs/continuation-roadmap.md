# MRTG AZ-104 Continuation: Labs 33-52

Adapted from the saved continuation curriculum, version 1.0 (December 24, 2026); repository status updated December 26, 2026.

[Portfolio](../README.md) · [All labs](progress.md) · [Cost ledger](cost-ledger.md) · [Objective coverage crosswalk](continuation-objective-coverage.csv) · [Execution record template](../templates/lab-execution-record.md)

## Purpose

Continue Monroe Redstone Technology Group after Lab 32 with 20 focused assignments, Labs 33-52. The emphasis is independent administration, diagnosis and evidence that a control works. This is a curriculum with actionable task cards, not twenty executed deployments or a set of fully tested click-by-click scripts.

## Starting point

**32 of 52 labs validated; 20 planned.** Labs 01–32 retain their documented results. Lab 32 completed a guided rebuild and operations handover; it did not demonstrate an independent assessment. Labs 33–52 are planned assignments with no execution results. Carry forward existing evidence without repeating it solely for numbering.

## What this builds on

Existing records already include private endpoints, AD DS-backed Azure Files, VMSS scaling, ACR/ACI/Container Apps, App Service slots, KQL, real notifications, Azure Backup restore and live ASR test failover. The extension changes the problem or closes a recorded limit rather than treating these services as new.

## MRTG continuity

Keep the existing personal tenant/subscription, local AD foundation, naming convention, tag baseline and repository structure. Document any new metadata requirement before implementation. Preserve completed evidence. Rebuild disposable cloud dependencies from source when needed; no permanent all-services environment is required.

## License and scope baseline

Retain Entra Free and assigned groups. No paid Entra/Microsoft 365 user-license purchase or trial is required. Premium identity features remain outside required live work. Azure services can still incur charges. SSPR and license-assignment objectives remain explicit study/prerequisite gaps when no eligible license exists. This is a simulated commercial Azure environment with government-contractor-style operational records, not an Azure Government deployment or a compliance certification.

## Roadmap

| Lab | Planned assignment | Focus | Mode | Status |
|---|---|---|---|---|
| 33 | [Why does this identity have access?](../labs/lab-33-why-does-this-identity-have-access/README.md) | Identity and governance | B | Planned |
| 34 | [From policy findings to remediation](../labs/lab-34-from-policy-findings-to-remediation/README.md) | Identity and governance | A/B | Planned |
| 35 | [Moves, locks and inherited permissions](../labs/lab-35-moves-locks-and-inherited-permissions/README.md) | Identity and governance | A/B | Planned |
| 36 | [Inventory, cost and administration with two shells](../labs/lab-36-inventory-cost-and-administration-with-two-shells/README.md) | Identity and governance | A | Planned |
| 37 | [Prove a SAS was revoked](../labs/lab-37-prove-a-sas-was-revoked/README.md) | Storage | B | Planned |
| 38 | [Storage retention and tiering under a time limit](../labs/lab-38-storage-retention-and-tiering-under-a-time-limit/README.md) | Storage | B/C | Planned |
| 39 | [Azure Files: find the failed permission gate](../labs/lab-39-azure-files-find-the-failed-permission-gate/README.md) | Storage | C | Planned |
| 40 | [One storage error, three possible layers](../labs/lab-40-one-storage-error-three-possible-layers/README.md) | Storage and networking | B | Planned |
| 41 | [Repair configuration drift with Bicep](../labs/lab-41-repair-configuration-drift-with-bicep/README.md) | Compute and deployment | B | Planned |
| 42 | [VM deployment, encryption and boot recovery](../labs/lab-42-vm-deployment-encryption-and-boot-recovery/README.md) | Compute | B/C | Planned |
| 43 | [Container identity, revisions and scaling](../labs/lab-43-container-identity-revisions-and-scaling/README.md) | Compute | B | Planned |
| 44 | [App Service: outbound access and recoverable configuration](../labs/lab-44-app-service-outbound-access-and-recoverable-configuration/README.md) | Compute | C | Planned |
| 45 | [Effective routes, rules and nontransitive peering](../labs/lab-45-effective-routes-rules-and-nontransitive-peering/README.md) | Networking | B | Planned |
| 46 | [Healthy probe, broken application](../labs/lab-46-healthy-probe-broken-application/README.md) | Networking | B | Planned |
| 47 | [DNS records, zone links and delegation](../labs/lab-47-dns-records-zone-links-and-delegation/README.md) | Networking | B | Planned |
| 48 | [Close the private administrator-entry gap](../labs/lab-48-close-the-private-administrator-entry-gap/README.md) | Networking | B/C | Planned |
| 49 | [Collect the guest evidence an activity log cannot show](../labs/lab-49-collect-the-guest-evidence-an-activity-log-cannot-show/README.md) | Monitoring | B | Planned |
| 50 | [Choose the right vault and verify the restore](../labs/lab-50-choose-the-right-vault-and-verify-the-restore/README.md) | Monitoring and recovery | C | Planned |
| 51 | [Independent operations incident exercise](../labs/lab-51-independent-operations-incident-exercise/README.md) | Integrated administration | B | Planned |
| 52 | [Readiness review and targeted repeat plan](../labs/lab-52-readiness-review-and-targeted-repeat-plan/README.md) | Integrated review | A | Planned |

Mode A: administration/local work with no new metered workload expected. Mode B: short metered deployment. Mode C: substantial prerequisite, service-tier, retention or cost gate. A/B and B/C depend on the chosen implementation. None means guaranteed zero cost.

## Pace and readiness

Aim for two 60-90 minute sessions per week with a short review. Twenty assignments may take roughly 10-16 weeks or longer because some need multiple sessions. This is a pacing option, not a required delay before the exam. Review readiness after each four-lab block. If an objective is already independently demonstrated, choose a fresh variant or skip its repeat and record why. Do not extend the series simply to increase the lab count.

## Operating rules

### Budget continuity

The original $100 additional-cash tolerance is a ceiling for the existing series, not a fresh $100 for this extension. Remaining allowance is unknown until the ledger is reconciled. Preserve the original review at $70 cumulative cash spending and stop-new-paid-work threshold at $85 unless you deliberately revise the plan. Do not assume credits remain.

### Cost before build

Estimate SKU/region, runtime, data transfer, diagnostics, backups and residual storage before each paid task. Budgets notify; they do not shut resources down. Deallocation can leave disks/IPs and other charges. Do not promise an exact extension total before pricing the actual designs.

### Workload boundaries

Use only synthetic identities/data and separate lab groups. Verify tenant, subscription, region, quota, role permissions, provider registration and current service prerequisites. Choose supported small SKUs, not a remembered size unavailable in the current subscription. Reuse administrator recovery access and never experiment on employer/client resources.

### Evidence first

Record expected result, actual result, UTC time and evidence. Isolate one fault at a time, use a fresh request/session where needed, and retain a working control. Deployment success, configured automation and observed execution are different claims. Screenshots should answer a validation question rather than document every click.

### Safe change and cleanup

Define the rollback before a fault. Keep management access available. Remove lab roles, users/groups, policy assignments, diagnostic settings and shared-scope artifacts as well as resource groups. Record soft-deleted/retained resources and follow up on delayed cost reporting. Do not weaken shared retention/immutability.

## Per-session rhythm

1. Review one short Udemy topic and the matching current Learn reference. Record actual lecture/module titles; no invented course numbers.
2. Predict the normal and failed behavior before building.
3. Build, test and diagnose one variation. Use the portal to inspect unfamiliar features; use CLI/PowerShell and Bicep deliberately across the series.
4. Save brief evidence, explain the result and complete cleanup before documentation polishing.

## Completion rule

A lab is Validated only after the selected live scope passes, faults are resolved, you can explain the result and cleanup is verified. Record partially tested features individually. Use Planned, In progress, Validated, Needs repeat, or Design-only. A design-only segment is useful study but does not establish hands-on completion. No checklist begins prechecked.

## Exam coverage and remaining gates

The saved curriculum used the official guide available on December 24, 2026. This repository update does not freshly verify exam objectives or service support. Recheck the [official study guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/az-104) before booking and current implementation prerequisites before each build. Labs 33-36, 37-40, 41-44, 45-48 and 49-50 reinforce the domains listed in the roadmap; 51-52 integrate them. This extension supplements Labs 01-32 rather than replacing their coverage.

The [objective coverage crosswalk](continuation-objective-coverage.csv) is a planning crosswalk, not a claim that every objective has been tested. It flags live SSPR and license management, custom hostname/certificate binding, actual lifecycle automation, availability-set deployment, subscription/region VM moves, and cost-gated recovery/monitoring work for review. Existing tests at one scope do not establish every adjacent feature.

## Repository use

The planned curriculum is now included in this repository, with individual task cards for Labs 33–52. Keep the existing README/progress history and operating records. Update architecture, access-control matrix, decisions, cost ledger, licensing notes and progress with actual results. Source/template directories remain the existing top-level templates/ and scripts/. Publishing these planning pages does not deploy resources or validate any of the new assignments. Use the [execution record](../templates/lab-execution-record.md) for pending results and the [completed lab format](../templates/lab-readme.md) after validation.
