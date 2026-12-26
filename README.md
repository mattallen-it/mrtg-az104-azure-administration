# MRTG Azure Administration

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Labs validated](https://img.shields.io/badge/Labs_validated-32_of_32-2E7D32)

An Azure administration portfolio for the fictional **Monroe Redstone Technology Group (MRTG)**. The work connects identity and access control, resource governance, networking, storage, troubleshooting, and recovery.

**32 of 32 labs validated: Labs 01–32.** Lab 16 now includes AD DS authentication, private VPN connectivity, Finance/HR permission tests and cleanup. Lab 18 demonstrates a parameterized Bicep deployment, controlled changes, preflight rejection and a clean rebuild from unchanged source. Lab 19 validates VM capacity changes, UUID-based disk persistence and container-scoped managed-identity access using an SSH fallback; Bastion session failure remains unresolved. Lab 20 verifies snapshot recovery and resource-group relocation with original file hashes matching before and after the move. Lab 21 verifies zonal scale-set placement, service failure/recovery and manual plus CPU-driven autoscale 2 → 3 → 2; posted usage was USD 0.34. Lab 22 verifies managed-identity image delivery to ACI and Container Apps, HTTPS ingress fault/recovery, template hashes and cleanup; November 20 posted usage was USD 0.32. Lab 23 verifies a Python App Service deployment, runtime configuration, HTTPS redirect, access denial/recovery and cleanup; attributable cost remains unconfirmed. Lab 24 verifies staging promotion and rollback with production versions 1.0 → 2.0 → 1.0, slot-setting follow-ups, matching release hashes and cleanup; November 22 posted usage was USD 0.06, with final billing unverified. Lab 25 verifies Activity Log export, KQL failure investigation, token-object attribution, deletion recovery and cleanup; cost remains unconfirmed. Lab 26 verifies real alert email delivery, notification suppression, restored delivery, budget configuration and group absence. Lab 27 verifies private HTTP 200 → NSG timeout → 200, named-rule diagnosis, Connection Monitor recovery and separate monitor/group cleanup; November 26 posted group usage was USD 0.69, excluding the separately stored monitor. Lab 28 verifies Azure Backup disk restore after deletion/corruption with three original SHA-256 matches, active-resource cleanup and a retained soft-deleted vault; November 28 posted usage was USD 1.49 for both lab groups, excluding shared backup snapshots. Lab 29 verifies East US to West US 2 ASR test failover, matching proof-file SHA-256, kernel-module remediation and cleanup; test job duration was 2m 29s, not application RTO. Its December 1 review shows USD 0.78 posted November usage across all three lab groups, with final billing unverified. Lab 30 verifies manual Finance → HR → leaver access, container-scoped group RBAC, blocked fresh sign-in with 50057 and cleanup; December 5 posted group usage was below USD 0.01, with final billing unverified. Lab 31 integrates Bicep deployment/change review, private managed-identity access, named NSG fault/recovery, original-version Blob recovery with matching SHA-256, OAuth log attribution and cleanup; December 13 posted group usage was USD 0.18, with final billing unverified. Lab 32 validates a guided private-worker rebuild, read-only data boundary, delayed permission-removal enforcement, authorization recovery and group cleanup; posted cost remains unverified. Each completed lab follows the same structure: outcome, business problem, environment, work performed, validation, troubleshooting, cleanup, and evidence limits.

[Lab progress](docs/progress.md) · [Architecture](docs/architecture.md) · [Access matrix](docs/access-control-matrix.md) · [Cost ledger](docs/cost-ledger.md)

## Demonstrated work

| Lab | Demonstrated work | Status |
|---|---|---|
| [01 — Subscription inventory and cost baseline](labs/lab-01-subscription-inventory-and-cost-baseline/README.md) | Active subscription and Owner access verified; monthly budget configured; tagged resource group created and removed | Validated |
| [02 — Resource organization and management hierarchy](labs/lab-02-resource-organization-and-management-hierarchy/README.md) | Departmental groups and tags validated; inherited Owner access and management hierarchy inspected; groups removed | Validated |
| [03 — Employee and contractor lifecycle](labs/lab-03-employee-and-contractor-lifecycle/README.md) | Synthetic identities and memberships managed through onboarding, transfer, offboarding, and cleanup | Validated |
| [04 — Scoped administration](labs/lab-04-scoped-administration/README.md) | Group-based Reader and Contributor access scoped to Operations; permitted and denied actions tested under separate identities | Validated |
| [05 — Guardrails with policy and locks](labs/lab-05-guardrails-with-policy-and-locks/README.md) | Central US group created; East US blocked in the portal by the named policy; Delete lock prevented deletion; resource group and policy removed | Validated |
| [06 — Password reset and account recovery operations](labs/lab-06-password-recovery-and-licensing/README.md) | Administrator reset, password-change and recovery sign-in evidence, reset-target audit review, and active-user cleanup | Validated |
| [07 — Access review and cost review](labs/lab-07-access-review-and-cost-review/README.md) | Excessive Contributor corrected to Reader; reviewer read succeeded and tag write was denied; temporary objects removed | Validated |
| [08 — Address plan and subnets](labs/lab-08-address-plan-and-subnets/README.md) | Two private subnets deployed; overlapping range rejected by portal validation; original subnets verified and resource group removed | Validated |
| [09 — Traffic permissions](labs/lab-09-traffic-permissions/README.md) | ASG-based HTTP access tested through removal and restoration; port 8081 blocked; resource group deleted | Validated |
| [10 — Peering and route investigation](labs/lab-10-peering-and-route-investigation/README.md) | Private-IP traffic verified across peered VNets; a more specific drop route caused failure; route removal restored connectivity; cleanup and posted costs reviewed | Validated |
| [11 — Name resolution and application availability](labs/lab-11-name-resolution-and-application-availability/README.md) | Private DNS and an internal load balancer tested with two web backends; backend failure and DNS misconfiguration isolated and recovered; cleanup verified; USD 0.15 posted cost reviewed | Validated |
| [12 — Private access and administrator entry](labs/lab-12-private-access-and-administrator-entry/README.md) | Service and private endpoint blob reads with a container-scoped managed identity; private DNS, Bastion entry, public access denial, cleanup and USD 1.74 posted cost reviewed | Validated |
| [13 — Storage baseline and transfer](labs/lab-13-storage-baseline-and-transfer/README.md) | Entra-authenticated upload/download of three synthetic files; SHA-256 mismatch detected, CSV downloaded again, all final hashes matched; resource group cleanup verified | Validated |
| [14 — Data access boundaries](labs/lab-14-data-access-boundaries/README.md) | Account Reader versus blob-data access tested; container-scoped reads allowed, restricted-container reads and uploads denied; read-only SAS GET 200/PUT 403; old/new key rotation tests and redacted cost review | Validated |
| [15 — Recover an accidental document deletion](labs/lab-15-recover-an-accidental-document-deletion/README.md) | Soft-delete and overwritten-version recovery verified by SHA-256; lifecycle policy exported; cleanup verified | Validated |
| [16 — Department file access and the AD bridge](labs/lab-16-department-file-access-and-the-ad-bridge/README.md) | Snapshot recovery; rebuilt private-endpoint/VPN access with AD DS, Finance/HR folder boundaries, AES-256 Kerberos and cleanup | Validated |
| [17 — Replication and storage incident drill](labs/lab-17-replication-and-storage-incident-drill/README.md) | New block blob replicated; source status Complete; initial and post-network-recovery SHA-256 matches; 403 fault/recovery, cleanup verified | Validated |
| [18 — Reproducible MRTG deployment](labs/lab-18-reproducible-mrtg-deployment/README.md) | Parameterized Bicep baseline; tag override, invalid-priority preflight rejection, clean rebuild, identical outputs and source hashes, no-change plan and cleanup | Validated |
| [19 — VM lifecycle](labs/lab-19-vm-lifecycle/README.md) | Ubuntu deployment, SSH fallback, data disk, deallocation/resize/return with matching SHA-256; managed-identity read 200, write/cross-container 403; cleanup | Validated |
| [20 — Disk recovery and relocation](labs/lab-20-disk-recovery-and-relocation/README.md) | Incremental snapshot recovery after deletion/overwrite; three original SHA-256 matches before and after restored-disk resource-group move; cleanup reviewed | Validated |
| [21 — Availability and scale](labs/lab-21-availability-and-scale/README.md) | Two-zone Flexible VMSS; service fault/recovery; cloud-init bootstrap; manual and CPU autoscale 2 → 3 → 2; cleanup reviewed and USD 0.34 posted cost | Validated |
| [22 — Container delivery](labs/lab-22-container-delivery/README.md) | Registry-scoped AcrPull; ACI HTTP 200; Container Apps HTTPS 200, wrong-port 503 and restored 200; original ARM templates, cleanup and USD 0.32 posted usage (November 20) | Validated |
| [23 — Managed web application](labs/lab-23-managed-web-application/README.md) | Linux F1 Python deployment after quota resolution; configuration change, HTTPS 301/200, IPv4 restriction 403 and recovery 200; source hashes and cleanup | Validated |
| [24 — Controlled application release](labs/lab-24-controlled-application-release/README.md) | Linux S1 staging promotion and rollback, production 1.0 → 2.0 → 1.0; sticky-setting follow-ups, HTTPS checks, release hashes and cleanup | Validated |
| [25 — Logs and operational questions](labs/lab-25-logs-and-operational-questions/README.md) | Administrative Activity Log export; five KQL queries, ScopeLocked investigation, token-object fingerprint match, successful retry and cleanup | Validated |
| [26 — Actionable alerts](labs/lab-26-actionable-alerts/README.md) | Real failed-delete alerts; email delivery, suppression None → Suppressed → None, restored notification, budget recheck and group absence | Validated |
| [27 — Network incident response](labs/lab-27-network-incident-response/README.md) | Private client/app HTTP baseline, targeted NSG denial, IP flow diagnosis, monitored recovery and cleanup; USD 0.69 posted group usage (November 26), total lab cost unverified | Validated |
| [28 — Backup with a proven restore](labs/lab-28-backup-with-a-proven-restore/README.md) | Azure Backup restore after file deletion/corruption; read-only restored disk and three matching original SHA-256 hashes; active cleanup, soft-deleted vault and USD 1.49 posted group usage | Validated |
| [29 — Regional recovery exercise](labs/lab-29-regional-recovery-exercise/README.md) | East US to West US 2 ASR test failover; original proof-file SHA-256 match, error 151141 remediation, 2m 29s service job, cleanup and USD 0.78 posted usage (December 1 review) | Validated |
| [30 — Joiner, mover, leaver across services](labs/lab-30-joiner-mover-leaver-across-services/README.md) | Manual department transfer with Finance/HR allowed reads and cross-department list denials; account disablement, session revocation, fresh sign-in failure 50057 and cleanup | Validated |
| [31 — MRTG Azure operations capstone](labs/lab-31-mrtg-azure-operations-capstone/README.md) | Bicep deployment and reviewed change; private managed-identity data access; NSG timeout/recovery; Blob version restore with matching SHA-256; OAuth logs and cleanup | Validated |
| [32 — Guided workload rebuild and operations handover](labs/lab-32-rebuild-review-and-exam-readiness/README.md) | Private worker DNS/TLS, operations read 200 with write/restricted-list 403, delayed Reader removal, 403 fault and bounded recovery; handover and cleanup | Validated |

[View all 32 labs and progress](docs/progress.md)

## How to review this portfolio

Start with a lab's **Outcome** and **Validation results**, then inspect its **Evidence and limits** and complete screenshot gallery. Setup forms, observed behavior, recovery tests, and cleanup are distinguished so the conclusions can be checked against the captures.

- **Identity and governance — Labs 01–07:** subscription ownership, organization, joiner/mover/leaver administration, scoped Azure RBAC, policy and locks, administrator-assisted account recovery, and manual least-privilege review.
- **Networking — Labs 08–12:** address planning, ASG traffic tests, peering and route failure/recovery, DNS and backend fault isolation, and managed-identity storage access through service and private endpoints.
- **Storage and recovery — Labs 13–17:** byte-level transfer verification, container-scoped permissions, read-only SAS tests, key rotation, soft-delete recovery, version recovery, and Lab 16 file-share snapshot recovery plus AD DS authentication and department folder boundaries over VPN/private endpoint; Lab 17 object replication, SHA-256 verification and a controlled network fault/recovery.

- **Infrastructure as code — Lab 18:** Bicep build, what-if review, parameter overrides, provider validation, baseline restoration and clean rebuild; preserved source, checksums and matching output exports.

- **Compute and workload identity — Lab 19:** VM deployment, guest access, managed disk and UUID boot mount, resize and return with unchanged data; container-scoped managed identity with positive and negative access tests. Bastion provisioning succeeded but session entry remained unresolved.

- **Disk recovery and relocation — Lab 20:** manually quiesced incremental snapshot, controlled deletion/overwrite, read-only restored filesystem, resource-group relocation and post-reattachment integrity checks.

## Evidence and operating boundaries

These are historical disposable lab deployments. Temporary lab resources were removed after testing; retained subscription, budget, directory, and shared-resource state is recorded in each lab. Directory cleanup captures distinguish active-user removal from permanent deletion.

Reported usage is a dated snapshot, not a final invoice. November 15 reviews show Lab 19 USD 0.05 and Lab 20 USD 0.03 across both groups. Lab 21’s November 16 review shows USD 0.34. November 22 follow-ups confirm Lab 16 USD 5.88, Lab 19 USD 0.05, Lab 20 USD 0.03, Lab 21 USD 0.34, Lab 22 USD 0.32 and Lab 24 USD 0.06; Labs 15 and 17 are each below USD 0.01. These are dated snapshots of the same historical usage, not additional amounts to add to prior reviews. Lab 18 was unavailable in the November cost-filter search; its attributable cost remains unverified. Labs 13–14 and 23 show USD 0.00 breakdown tiles with an unavailable Actual cost total; this does not establish zero final cost. Lab 14 states the limits of attributing a SAS denial to revocation. Lab 15 verifies both recovery downloads with matching SHA-256 hashes; the lifecycle tier transition was configured but not observed.

The series uses **Microsoft Entra ID Free** without a paid Entra or Microsoft 365 license purchase or trial. Premium identity features remain study/design topics. Azure resource charges and software rights are considered separately.

## Operating records

[Architecture](docs/architecture.md) · [Access matrix](docs/access-control-matrix.md) · [Decisions](docs/decisions.md) · [Cost ledger](docs/cost-ledger.md) · [Licensing and prerequisites](docs/licensing-and-prerequisites.md)

## Related MRTG projects

[Enterprise IAM](https://github.com/mattallen-it/MRTG-Enterprise-IAM-Lab-Series) · [AZ-900: The Bridge](https://github.com/mattallen-it/mrtg-az900-the-bridge) · [SC-900](https://github.com/mattallen-it/mrtg-sc900-security-compliance-identity)

## Scope and documentation

MRTG is a simulated enterprise using synthetic data in a personal lab environment. Results describe the tested actions and captured states, with untested behavior and retained resources identified. This portfolio does not represent production administration or regulatory compliance certification.

AI assists with planning and documentation; the author performs and validates the Azure work. Published evidence is reviewed for sensitive information. [Repository maintenance](CONTRIBUTING.md) defines the lab format and validation checks.

[MIT License](LICENSE)
