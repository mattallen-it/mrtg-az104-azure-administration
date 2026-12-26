# Lab Portfolio

**32/52 labs validated (Labs 01–32); 20 planned (Labs 33–52).** Lab 32 validates its executed guided-rebuild scope; it does not establish independent exam readiness. Each validated record separates configuration, observed results, troubleshooting, cleanup and evidence limits.

[Continuation roadmap](continuation-roadmap.md) · [Next: Lab 33](../labs/lab-33-why-does-this-identity-have-access/README.md). The continuation task cards are planning records; no new Azure execution or cleanup is claimed.

[Availability and scale](../labs/lab-21-availability-and-scale/README.md) verifies initial placement across two zones, web-service failure/recovery, automatic application bootstrap on scale-out, and manual plus CPU-driven autoscale **2 → 3 → 2**. Final HTTP samples passed through both remaining backends. The gallery publishes **34 screenshots**, including author-redacted cleanup, cost and NSG captures.

The November 16 Lab 21 posted-cost snapshot is **USD 0.34**, not a final invoice. Earlier labs retain their own limits: configured features do not establish observed execution, failed administrator entry is not reported as successful, and unavailable cost data is not assumed zero. See each lab and the [cost ledger](cost-ledger.md) for scope and dates.

[Container delivery](../labs/lab-22-container-delivery/README.md) validates registry-scoped managed-identity image pulls to ACI and Container Apps, HTTP/HTTPS 200, ingress 503 → 200 recovery, matching template hashes and group absence. Its 18 screenshots, including three dated cost reviews, and two original ARM templates are published. Posted usage increased from **USD 0.28 on November 19** to **USD 0.32 on November 20**; neither snapshot is a final invoice.

[Managed web application](../labs/lab-23-managed-web-application/README.md) records quota escalation, successful Linux F1 deployment, a setting change without redeployment, HTTP 301 and IPv4 403 → 200. Its 16 screenshots and original source ZIP are retained; group absence is verified and attributable cost remains unconfirmed.

[Controlled application release](../labs/lab-24-controlled-application-release/README.md) verifies production 1.0 → 2.0 → 1.0, staging environment rechecks after both swaps, HTTPS application/health samples, matching release hashes and group deletion. Its 16 screenshots and original artifacts are retained. November 22 attributable posted usage was USD 0.06; final billing remains unverified.

[Logs and operational questions](../labs/lab-25-logs-and-operational-questions/README.md) publishes 19 screenshots and five original KQL queries with saved results. ScopeLocked failure, matching token object fingerprint, successful retry and export/group cleanup are verified; raw Caller mismatch and unconfirmed cost remain documented.

[Actionable alerts](../labs/lab-26-actionable-alerts/README.md) publishes 24 screenshots of real failed-deletion alerts with suppression None → Suppressed → None and sample/live email delivery. Budget configuration and both groups absent are verified; exact deletion timing and attributable costs remain unverified.

**Cost follow-ups reconciled:** November 22 reviewed captures are published for Labs 13–17 and 19–24. Labs 13, 14 and 23 show USD 0.00 service breakdowns with Actual --; Labs 15 and 17 each show below USD 0.01. Repeated totals are snapshots of the same usage and must not be added together. November 23 filter follow-ups for Labs 18, 25 and 26 are also published; no further screenshot is requested for these completed reviews.

[Network incident response](../labs/lab-27-network-incident-response/README.md) records private client HTTP 200 → timeout → 200, IP flow denial by the named NSG rule, local app health during the fault, Connection Monitor green → red → green and verified monitor/group cleanup. Twenty-one reviewed screenshots are indexed, including the November 26 cost follow-up: USD 0.69 posted for the disposable group. The separate monitor is outside that cost filter; final total remains unverified.

[Backup with a proven restore](../labs/lab-28-backup-with-a-proven-restore/README.md) publishes 30 screenshots of Azure Backup protection, two filesystem-consistent recovery points, controlled file loss/corruption and disk restore with all three original SHA-256 hashes matching. Both lab groups and the targeted restore point collection were removed. The vault remains soft-deleted with purge scheduled December 11, 2026; permanent purge is unverified. November 28 posted usage is USD 1.49 for both lab groups, excluding shared-group snapshot charges; final total remains unverified.

[Regional recovery exercise](../labs/lab-29-regional-recovery-exercise/README.md) publishes 28 reviewed screenshots, including two author-redacted inventory replacements and the December 1 cost review. East US to West US 2 ASR test failover and a matching proof-file SHA-256 were validated after kernel error 151141 remediation. Azure reported 2m 29s for test failover and 1m 11s for cleanup; these are job durations, not application RTO. Replication removal and all three lab-group deletions were verified. The December 1 review shows USD 0.78 posted November usage across those groups; final billing, credits and cash spend remain unverified.

[Joiner, mover, leaver across services](../labs/lab-30-joiner-mover-leaver-across-services/README.md) publishes 31 reviewed screenshots, including two author-redacted replacements and the December 5 cost review. Alex’s Finance read / HR list denial changed to HR read / Finance list denial after manual membership changes. Account disablement, zero memberships, successful session-revocation request and fresh sign-in failure 50057 were observed. The lab resource group and department groups were removed; Alex remains in Deleted users. Existing-token invalidation was not verified. December 5 posted December usage was below USD 0.01 for the lab group; final billing and cash spend remain unverified.

[MRTG Azure operations capstone](../labs/lab-31-mrtg-azure-operations-capstone/README.md) publishes 27 reviewed screenshots, including the December 13 cost review, and a curated artifact set. Bicep baseline/revision deployments, private DNS, worker OAuth operations/restricted-list denial, named NSG timeout/recovery and version-based Blob restoration with original SHA-256 were observed. Logs matched the worker fingerprint. Group absence, temporary-key absence and three retained Network Watchers were recorded. Raw identifier-bearing state exports are excluded. December 13 posted December usage was USD 0.18 for the lab group; final billing, cash spend and permanent workspace-data purge remain unverified.

[Guided workload rebuild and operations handover](../labs/lab-32-rebuild-review-and-exam-readiness/README.md) publishes 30 reviewed screenshots, the guided operations handover, and seven original execution records with their verified archive/manifest. Private DNS/TLS, read-only operations access, write/restricted-list denial and 200 to 403 to 200 authorization recovery were observed. An early post-removal read remained allowed; exact revocation latency/cache cause is not established. Group absence at 22:44:42Z and operator-confirmed downloaded-key deletion complete the cleanup record. Handover answers were clarified with guidance; posted cost is unverified.

## Lab index

| Lab | Assignment | Status |
|---|---|---|
| 01 | [Subscription inventory and cost baseline](../labs/lab-01-subscription-inventory-and-cost-baseline/README.md) | Validated — portal baseline |
| 02 | [Resource organization and management hierarchy](../labs/lab-02-resource-organization-and-management-hierarchy/README.md) | Validated — organization and inheritance |
| 03 | [Employee and contractor lifecycle](../labs/lab-03-employee-and-contractor-lifecycle/README.md) | Validated — directory state |
| 04 | [Scoped administration](../labs/lab-04-scoped-administration/README.md) | Validated — scoped Azure RBAC |
| 05 | [Guardrails with policy and locks](../labs/lab-05-guardrails-with-policy-and-locks/README.md) | Validated — policy and delete lock |
| 06 | [Password reset and account recovery operations](../labs/lab-06-password-recovery-and-licensing/README.md) | Validated — administrator-assisted recovery |
| 07 | [Access review and cost review](../labs/lab-07-access-review-and-cost-review/README.md) | Validated — manual access and cost review |
| 08 | [Address plan and subnets](../labs/lab-08-address-plan-and-subnets/README.md) | Validated — subnet configuration and overlap validation |
| 09 | [Traffic permissions](../labs/lab-09-traffic-permissions/README.md) | Validated — ASG traffic tests, cleanup and posted cost review |
| 10 | [Peering and route investigation](../labs/lab-10-peering-and-route-investigation/README.md) | Validated — peering, route failure/recovery, cleanup and posted costs |
| 11 | [Name resolution and application availability](../labs/lab-11-name-resolution-and-application-availability/README.md) | Validated — private DNS, load balancing, backend and DNS recovery, cleanup and posted costs |
| 12 | [Private access and administrator entry](../labs/lab-12-private-access-and-administrator-entry/README.md) | Validated — service/private endpoints, managed-identity blob read, Bastion, private DNS, public denial, cleanup and posted costs |
| 13 | [Storage baseline and transfer](../labs/lab-13-storage-baseline-and-transfer/README.md) | Validated — Entra-authenticated transfers, SHA-256 mismatch/retry and final matches, cleanup |
| 14 | [Data access boundaries](../labs/lab-14-data-access-boundaries/README.md) | Validated — scoped access, read-only SAS, key rotation and cleanup; SAS attribution limit documented |
| 15 | [Recover an accidental document deletion](../labs/lab-15-recover-an-accidental-document-deletion/README.md) | Validated — soft-delete/version recovery and SHA-256 matches; lifecycle configuration, cleanup and cost review |
| 16 | [Department file access and the AD bridge](../labs/lab-16-department-file-access-and-the-ad-bridge/README.md) | Validated — snapshot recovery; AD DS, VPN/private endpoint, department read/write and cross-read denial, AES-256 Kerberos; Azure/hosts/AD-object cleanup verified |
| 17 | [Replication and storage incident drill](../labs/lab-17-replication-and-storage-incident-drill/README.md) | Validated — new-blob object replication, Complete status, matching initial/post-recovery hashes, 403 network fault/recovery and cleanup |
| 18 | [Reproducible MRTG deployment](../labs/lab-18-reproducible-mrtg-deployment/README.md) | Validated — Bicep baseline, controlled tag override, invalid-priority preflight rejection, unchanged-source rebuild, matching outputs, no-change plan and cleanup |
| 19 | [VM lifecycle](../labs/lab-19-vm-lifecycle/README.md) | Validated — SSH fallback, disk/UUID mount, deallocate/resize/return with hash matches, managed-identity read/deny controls and cleanup; Bastion unresolved |
| 20 | [Disk recovery and relocation](../labs/lab-20-disk-recovery-and-relocation/README.md) | Validated — snapshot recovery, three original SHA-256 matches before/after restored-disk group relocation; cleanup reviewed, local key removed |
| 21 | [Availability and scale](../labs/lab-21-availability-and-scale/README.md) | Validated — zonal VMSS, service fault/recovery, manual and automatic 2 → 3 → 2 scaling; cleanup reviewed |
| 22 | [Container delivery](../labs/lab-22-container-delivery/README.md) | Validated — managed-identity image delivery, ACI/Container Apps HTTP tests, ingress fault/recovery, templates and cleanup |
| 23 | [Managed web application](../labs/lab-23-managed-web-application/README.md) | Validated — F1 Python deployment, runtime setting, HTTPS redirect, network 403/recovery 200, hashes and cleanup; service breakdown USD 0.00, Actual -- (November 22) |
| 24 | [Controlled application release](../labs/lab-24-controlled-application-release/README.md) | Validated — staging promotion and rollback, sticky-setting follow-ups, release hashes and cleanup; posted USD 0.06 (November 22) |
| 25 | [Logs and operational questions](../labs/lab-25-logs-and-operational-questions/README.md) | Validated — Administrative export, KQL timeline/failure, token-object attribution, delete recovery and cleanup |
| 26 | [Actionable alerts](../labs/lab-26-actionable-alerts/README.md) | Validated — real alerts, sample/live email, suppression and restored delivery, budget recheck and cleanup |
| 27 | [Network incident response](../labs/lab-27-network-incident-response/README.md) | Validated — private HTTP fault/recovery, named NSG diagnosis, Connection Monitor and cleanup |
| 28 | [Backup with a proven restore](../labs/lab-28-backup-with-a-proven-restore/README.md) | Validated — Azure Backup restore, original file hashes, cleanup and soft-delete retention |
| 29 | [Regional recovery exercise](../labs/lab-29-regional-recovery-exercise/README.md) | Validated — ASR regional test failover, original SHA-256 match, kernel remediation and cleanup |
| 30 | [Joiner, mover, leaver across services](../labs/lab-30-joiner-mover-leaver-across-services/README.md) | Validated — manual lifecycle, scoped data access, fresh sign-in block and cleanup |
| 31 | [MRTG Azure operations capstone](../labs/lab-31-mrtg-azure-operations-capstone/README.md) | Validated — reproducible private workload, scoped identity, fault/version recovery, logs and cleanup |
| 32 | [Guided workload rebuild and operations handover](../labs/lab-32-rebuild-review-and-exam-readiness/README.md) | Validated — guided private rebuild, read-only boundary, delayed revocation observation, authorization recovery, handover and cleanup |
| 33 | [Why does this identity have access?](../labs/lab-33-why-does-this-identity-have-access/README.md) | Planned |
| 34 | [From policy findings to remediation](../labs/lab-34-from-policy-findings-to-remediation/README.md) | Planned |
| 35 | [Moves, locks and inherited permissions](../labs/lab-35-moves-locks-and-inherited-permissions/README.md) | Planned |
| 36 | [Inventory, cost and administration with two shells](../labs/lab-36-inventory-cost-and-administration-with-two-shells/README.md) | Planned |
| 37 | [Prove a SAS was revoked](../labs/lab-37-prove-a-sas-was-revoked/README.md) | Planned |
| 38 | [Storage retention and tiering under a time limit](../labs/lab-38-storage-retention-and-tiering-under-a-time-limit/README.md) | Planned |
| 39 | [Azure Files: find the failed permission gate](../labs/lab-39-azure-files-find-the-failed-permission-gate/README.md) | Planned |
| 40 | [One storage error, three possible layers](../labs/lab-40-one-storage-error-three-possible-layers/README.md) | Planned |
| 41 | [Repair configuration drift with Bicep](../labs/lab-41-repair-configuration-drift-with-bicep/README.md) | Planned |
| 42 | [VM deployment, encryption and boot recovery](../labs/lab-42-vm-deployment-encryption-and-boot-recovery/README.md) | Planned |
| 43 | [Container identity, revisions and scaling](../labs/lab-43-container-identity-revisions-and-scaling/README.md) | Planned |
| 44 | [App Service: outbound access and recoverable configuration](../labs/lab-44-app-service-outbound-access-and-recoverable-configuration/README.md) | Planned |
| 45 | [Effective routes, rules and nontransitive peering](../labs/lab-45-effective-routes-rules-and-nontransitive-peering/README.md) | Planned |
| 46 | [Healthy probe, broken application](../labs/lab-46-healthy-probe-broken-application/README.md) | Planned |
| 47 | [DNS records, zone links and delegation](../labs/lab-47-dns-records-zone-links-and-delegation/README.md) | Planned |
| 48 | [Close the private administrator-entry gap](../labs/lab-48-close-the-private-administrator-entry-gap/README.md) | Planned |
| 49 | [Collect the guest evidence an activity log cannot show](../labs/lab-49-collect-the-guest-evidence-an-activity-log-cannot-show/README.md) | Planned |
| 50 | [Choose the right vault and verify the restore](../labs/lab-50-choose-the-right-vault-and-verify-the-restore/README.md) | Planned |
| 51 | [Independent operations incident exercise](../labs/lab-51-independent-operations-incident-exercise/README.md) | Planned |
| 52 | [Readiness review and targeted repeat plan](../labs/lab-52-readiness-review-and-targeted-repeat-plan/README.md) | Planned |
