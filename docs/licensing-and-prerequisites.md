# Licensing and service prerequisites

## Decision

**Series baseline: retain Entra Free; do not purchase paid Entra or Microsoft 365 user licenses or activate trials for this series.** Lab 06 validated administrator-assisted password recovery, password-change and sign-in evidence, audit review, and active-user cleanup using this baseline. The original live end-user SSPR exercise requires an eligible license. The completed-scope review below covers Labs 01–32. Labs 33–52 have a separate planned prerequisite inventory; neither review guarantees support for an implementation that has not yet been designed and tested.

Entra Free is already part of the Azure environment. Azure subscription charges, Entra user licenses, operating-system/software rights, and service-tier requirements are separate. “No Entra Premium required” does not mean “free lab.”

## Lab-by-lab review

| Lab | Scope | Entra Premium dependency / other prerequisites |
|---|---|---|
| 01 | [Subscription inventory and cost baseline](../labs/lab-01-subscription-inventory-and-cost-baseline/README.md) | Subscription, budget, tags; no premium identity feature. |
| 02 | [Resource organization and management hierarchy](../labs/lab-02-resource-organization-and-management-hierarchy/README.md) | Resource groups, tags, management hierarchy. |
| 03 | [Employee and contractor lifecycle](../labs/lab-03-employee-and-contractor-lifecycle/README.md) | Manual lifecycle and assigned security groups; no Lifecycle Workflows. |
| 04 | [Scoped administration](../labs/lab-04-scoped-administration/README.md) | Ordinary Azure RBAC; no PIM. |
| 05 | [Guardrails with policy and locks](../labs/lab-05-guardrails-with-policy-and-locks/README.md) | Azure Policy and locks. |
| 06 | [Password reset and account recovery operations](../labs/lab-06-password-recovery-and-licensing/README.md) | Administrator-assisted reset of a cloud-created non-admin user; no paid user-license purchase planned. SSPR remains excluded. |
| 07 | [Access review and cost review](../labs/lab-07-access-review-and-cost-review/README.md) | Manual role/membership review; automated Entra Access Reviews would require eligible P2/Governance licensing. |
| 08 | [Address plan and subnets](../labs/lab-08-address-plan-and-subnets/README.md) | VNet/subnet planning; resource charges depend on deployed test workloads. |
| 09 | [Traffic permissions](../labs/lab-09-traffic-permissions/README.md) | NSG/ASG rules and traffic tests. |
| 10 | [Peering and route investigation](../labs/lab-10-peering-and-route-investigation/README.md) | Peering/routes; peering and traffic may incur charges. |
| 11 | [Name resolution and application availability](../labs/lab-11-name-resolution-and-application-availability/README.md) | DNS/load balancer/backend workloads incur service charges. |
| 12 | [Private access and administrator entry](../labs/lab-12-private-access-and-administrator-entry/README.md) | Completed using Entra Free, a system-assigned managed identity, Storage endpoints and free Bastion Developer. VM, disk, Storage, private endpoint and DNS usage can incur Azure charges; no paid user license or trial was used. |
| 13 | [Storage baseline and transfer](../labs/lab-13-storage-baseline-and-transfer/README.md) | Completed with ordinary Azure RBAC and Entra user authentication, without paid user licenses or trials. One Standard LRS storage account; capacity, operations and transfer may incur Azure charges. Resource group removed; posted cost not captured. |
| 14 | [Data access boundaries](../labs/lab-14-data-access-boundaries/README.md) | Azure data roles, SAS, revocation and keys. |
| 15 | [Recover an accidental document deletion](../labs/lab-15-recover-an-accidental-document-deletion/README.md) | Versions, soft deletion and retained data can increase storage charges. |
| 16 | [Department file access and the AD bridge](../labs/lab-16-department-file-access-and-the-ad-bridge/README.md) | Implemented with existing local AD DS, default share permission and folder ACLs; no Entra synchronization or paid user-license purchase/trial. Metered Azure VPN/private endpoint/storage; Windows rights remain separate. |
| 17 | [Replication and storage incident drill](../labs/lab-17-replication-and-storage-incident-drill/README.md) | Two storage accounts, replication and network costs. |
| 18 | [Reproducible MRTG deployment](../labs/lab-18-reproducible-mrtg-deployment/README.md) | Implemented using Cloud Shell, Azure CLI/Bicep and ordinary Azure management permissions; no paid Entra/Microsoft 365 license or trial introduced. Empty Standard LRS storage and network configuration; final Azure resource cost unverified. Group deleted after rebuild validation. |
| 19 | [VM lifecycle](../labs/lab-19-vm-lifecycle/README.md) | Implemented with Entra Free, system-assigned managed identity and ordinary container-scoped Azure data RBAC; no paid user-license purchase or trial introduced. Canonical Ubuntu publisher read back; image terms reviewed. VM, managed disks, temporary public IP and storage have separate metered costs. Portal monthly estimates are recorded in the lab, not final usage; group deleted. Bastion Developer provisioned but session entry remained unresolved. |
| 20 | [Disk recovery and relocation](../labs/lab-20-disk-recovery-and-relocation/README.md) | Implemented with Canonical Ubuntu, local SSH, managed disks, incremental snapshot and ordinary Azure administration; no paid Entra/Microsoft 365 user-license purchase or trial. VM/disks, public IP, snapshot and diagnostics are metered separately. Both lab groups removed; final costs unverified. |
| 21 | [Availability and scale](../labs/lab-21-availability-and-scale/README.md) | Scale-set instances, disks and load-balancing costs. |
| 22 | [Container delivery](../labs/lab-22-container-delivery/README.md) | Registry, container compute and application service costs; choose images with appropriate licenses. |
| 23 | [Managed web application](../labs/lab-23-managed-web-application/README.md) | App Service plan and networking features; no premium identity feature specified. |
| 24 | [Controlled application release](../labs/lab-24-controlled-application-release/README.md) | Deployment slots require Standard, Premium or Isolated App Service plan; Free/Basic won't fulfill the slot test. |
| 25 | [Logs and operational questions](../labs/lab-25-logs-and-operational-questions/README.md) | Azure resource logs/KQL need service budgeting. Entra Free audit/sign-in retention is seven days; Graph activity logs require P1/P2. Choose log categories explicitly. |
| 26 | [Actionable alerts](../labs/lab-26-actionable-alerts/README.md) | Azure Monitor alert rules, notifications and log usage may incur charges. |
| 27 | [Network incident response](../labs/lab-27-network-incident-response/README.md) | Implemented with two Ubuntu VMs, Run Command, Network Watcher extensions, Connection Monitor and PerGB2018 workspace; no paid Entra/Microsoft 365 license or trial. Compute, disks, Standard public IPs and telemetry can incur charges; group/monitor cleanup verified; November 26 group usage USD 0.69, separate monitor excluded and final total unverified. |
| 28 | [Backup with a proven restore](../labs/lab-28-backup-with-a-proven-restore/README.md) | Implemented with Ubuntu, Azure Backup and Run Command; no paid Entra/Microsoft 365 user license or trial. VM, disks, protected instance, backup/snapshot storage and staging usage are metered separately. Both lab groups removed; vault soft-deleted with scheduled December 11 purge. November 28 posted group usage USD 1.49 excludes shared backup snapshots; complete final cost unverified. |
| 29 | [Regional recovery exercise](../labs/lab-29-regional-recovery-exercise/README.md) | Tabletop design has no premium identity dependency; live recovery incurs replication/recovery resource costs. |
| 30 | [Joiner, mover, leaver across services](../labs/lab-30-joiner-mover-leaver-across-services/README.md) | Completed with manually managed department groups, ordinary Azure RBAC and container-scoped Blob data roles. No new paid user license/trial, Lifecycle Workflows, PIM or dynamic user groups. Standard LRS storage usage is separately metered; posted cost unverified. |
| 31 | [MRTG Azure operations capstone](../labs/lab-31-mrtg-azure-operations-capstone/README.md) | Completed with ordinary Azure RBAC, system-assigned managed identity and Ubuntu 22.04; no new paid user license/trial or premium identity feature. VM/disk, NAT/public IP, private endpoint, Storage and Log Analytics are separately metered; posted cost unverified. |
| 32 | [Guided workload rebuild and operations handover](../labs/lab-32-rebuild-review-and-exam-readiness/README.md) | Executed guided private VM/Blob rebuild with Entra Free and a system-assigned identity; no premium user-license purchase or trial. VM/disk, NAT, private endpoint/DNS and storage remain metered. |

The classification is an engineering inference from the published scope and the official feature prerequisites below. Planned scopes are brief; deployment design, region availability, quotas, roles, software terms and current prices must be checked before execution.

## Features that would change the decision

| Feature | Licensing implication | Series decision |
|---|---|---|
| Ordinary users/groups and Azure RBAC | No premium feature specified in the current exercises | Assigned security groups and ordinary role assignments |
| Cloud-only forgotten-password SSPR | Eligible Microsoft 365 Business Standard/Business Premium or Entra P1/P2; license intended beneficiaries | Excluded from live scope; Lab 06 uses administrator assistance |
| Hybrid password writeback | Entra P1/P2 or Microsoft 365 Business Premium | Not implemented |
| Conditional Access | Entra P1; risk-based policies require P2 | Not required by current scopes |
| Dynamic user group membership | P1 coverage for each unique user in dynamic groups | Use assigned memberships |
| PIM | Entra P2 or eligible Governance licensing | Not required |
| Automated Access Reviews | P2 covers certain existing capabilities; advanced capabilities need Governance | Lab 07 is manual review |
| Lifecycle Workflows | Governance licensing; P2 alone is insufficient | Lab 30 uses manual administration |
| Managed identities for Azure resources | No managed-identity license requirement | Suitable for Lab 19 |
| Graph activity logs | P1/P2; storage/analytics destination also required | Not required for basic Azure resource KQL exercises |

Do not buy one license and assume it covers every beneficiary. Scope and license the users involved according to the feature's rules. A tenant-wide control being technically accessible does not establish licensing entitlement.

## Lab 16: implemented AD DS path

Lab 16 used existing Hyper-V domain controllers and a domain-joined Windows client, AD DS storage registration, a certificate-based P2S VPN and a file private endpoint. No Entra synchronization, Entra Domain Services deployment, or new paid Entra/Microsoft 365 user license/trial was introduced.

The tested share permission was default Storage File Data SMB Share Contributor for authenticated identities. Department groups received Windows folder ACLs; Finance/HR allowed and denied reads plus own-folder file creation were verified. This path did not test department-specific Azure RBAC share assignments. Microsoft documents default share permission as an option when local AD identities are not synchronized; see [share permission choices](https://learn.microsoft.com/en-us/azure/storage/files/storage-files-identity-assign-share-level-permissions).

Azure VPN gateway, public IP, private endpoint and storage charges are separate from identity licensing. The rebuilt Azure group was deleted November 12; final rebuild charges were not captured. Windows/Windows Server software rights are separate prerequisites and were not audited by these tests. No production licensing-entitlement claim is made.

## Monitoring and service tiers

Free Entra audit/sign-in history is seven days, compared with 30 days for P1/P2. Capture evidence promptly. The current Azure Monitor integration article lists Azure subscription, permissions and workspace prerequisites; it does not establish a blanket P1 requirement for all diagnostic export. Individual categories differ, particularly Graph activity logs. Basic Azure resource telemetry must not be confused with premium identity reporting.

Lab 24's slot test requires a supported paid App Service tier. Bastion, private endpoints, backup and live regional recovery also require service-specific cost estimates. Buying Entra Premium does not pay for any of those services.

## Operating rule

Keep Entra Free for the current revised series. Design every remaining lab to fit this baseline. Premium identity features are study/design topics, not required live exercises. If a feature cannot be demonstrated without a new user-license purchase, replace that portion with a supported hands-on alternative or explicitly labeled design assessment; do not claim the original feature was tested. Before each deployment, check the exact feature, eligible identity/license, Azure SKU/region, expected runtime, retained storage and cleanup path. Do not add Conditional Access, dynamic user groups, PIM, automated Access Reviews, Lifecycle Workflows, Microsoft 365 workloads or premium identity logs as required live tasks. A future change to the license baseline requires an explicit scope decision from the author. Trial eligibility and checkout terms were not verified; no purchase or trial was activated.

## Official references

- [SSPR licensing](https://learn.microsoft.com/en-us/entra/identity/authentication/concept-sspr-licensing)
- [Microsoft Entra licensing and managed identities](https://learn.microsoft.com/en-us/entra/fundamentals/licensing)
- [Dynamic membership licensing](https://learn.microsoft.com/en-us/entra/identity/users/groups-dynamic-membership)
- [Governance licensing](https://learn.microsoft.com/entra/id-governance/licensing-fundamentals)
- [Azure Files identity sources](https://learn.microsoft.com/en-us/azure/storage/files/storage-files-active-directory-overview)
- [App Service deployment slots](https://learn.microsoft.com/en-us/azure/app-service/deploy-staging-slots)
- [Entra log retention](https://learn.microsoft.com/en-us/entra/identity/monitoring-health/reference-reports-data-retention)
- [Entra logs and Azure Monitor](https://learn.microsoft.com/en-us/entra/identity/monitoring-health/howto-integrate-activity-logs-with-azure-monitor-logs)
- [Azure pricing calculator](https://azure.microsoft.com/en-us/pricing/calculator/)

[Lab portfolio](progress.md)

## Planned continuation prerequisites — Labs 33–52

These requirements come from the saved curriculum. Confirm current service support, quota, permissions and prices before execution. Retain Entra Free; live SSPR/license-assignment tasks stay gated without an eligible license. Azure service tiers and existing AD/software rights are separate prerequisites. No new license purchase or trial is required by this plan.

| Lab | Planned scope | Mode | Prerequisite gate |
|---|---|---|---|
| 33 | [Why does this identity have access?](../labs/lab-33-why-does-this-identity-have-access/README.md) | B | One tiny disposable storage account, two containers, two cloud-only non-admin test users, assigned groups; permission to manage test identities and scoped role assignments. |
| 34 | [From policy findings to remediation](../labs/lab-34-from-policy-findings-to-remediation/README.md) | A/B | Disposable resource group, a low-cost taggable resource, policy assignment permissions, and permission to grant the assignment identity its required narrow role. |
| 35 | [Moves, locks and inherited permissions](../labs/lab-35-moves-locks-and-inherited-permissions/README.md) | A/B | Two resource groups; a resource type currently supporting a group move; test user, Reader-style scoped assignment and lock permissions. Start with a small storage account if supported. |
| 36 | [Inventory, cost and administration with two shells](../labs/lab-36-inventory-cost-and-administration-with-two-shells/README.md) | A | Existing personal subscription; Azure CLI and Az PowerShell in a supported local or Cloud Shell environment; inspect any shell storage dependency. |
| 37 | [Prove a SAS was revoked](../labs/lab-37-prove-a-sas-was-revoked/README.md) | B | Disposable Blob account/container, one synthetic file, ability to create service SAS and stored access policy; keys and SAS remain private. |
| 38 | [Storage retention and tiering under a time limit](../labs/lab-38-storage-retention-and-tiering-under-a-time-limit/README.md) | B/C | Small synthetic dataset, supported Blob account, versioning/soft-delete permissions and a reviewed retention/tiering cost estimate. |
| 39 | [Azure Files: find the failed permission gate](../labs/lab-39-azure-files-find-the-failed-permission-gate/README.md) | C | Existing licensed local AD DS/client environment and the documented Lab 16 registration/private access path. No Entra synchronization or new paid user license is assumed. |
| 40 | [One storage error, three possible layers](../labs/lab-40-one-storage-error-three-possible-layers/README.md) | B | Disposable worker with managed identity, one Blob account/private endpoint and zone, restricted public access; scoped data roles and a positive baseline. |
| 41 | [Repair configuration drift with Bicep](../labs/lab-41-repair-configuration-drift-with-bicep/README.md) | B | A sanitized copy of the Lab 18/31 Bicep sources, separate disposable group and current Bicep/CLI. Keep the original evidence unchanged. |
| 42 | [VM deployment, encryption and boot recovery](../labs/lab-42-vm-deployment-encryption-and-boot-recovery/README.md) | B/C | Disposable supported Linux VM/SKU, current host-encryption prerequisites, quotas, boot diagnostics and an independent management path. No new encryption key service is required. |
| 43 | [Container identity, revisions and scaling](../labs/lab-43-container-identity-revisions-and-scaling/README.md) | B | Disposable ACR and Container App environment; a small known image; managed identity and supported registry permission model. Use the existing non-ABAC AcrPull path unless deliberately redesigning it. |
| 44 | [App Service: outbound access and recoverable configuration](../labs/lab-44-app-service-outbound-access-and-recoverable-configuration/README.md) | C | Small supported App Service paid tier for selected features, separate integration/private-endpoint subnets if used, storage and managed identity. Price the plan before creating it. |
| 45 | [Effective routes, rules and nontransitive peering](../labs/lab-45-effective-routes-rules-and-nontransitive-peering/README.md) | B | Three small VNets, two disposable endpoints, explicit address plan and approved management/bootstrap egress. Avoid an NVA, VPN gateway or firewall deployment for this exercise. |
| 46 | [Healthy probe, broken application](../labs/lab-46-healthy-probe-broken-application/README.md) | B | Small internal Standard Load Balancer, two disposable application backends and a client; enough approved budget for three short-lived endpoints. |
| 47 | [DNS records, zone links and delegation](../labs/lab-47-dns-records-zone-links-and-delegation/README.md) | B | Disposable private zone/VNet link and test client. Public-zone exercise uses an isolated zone and no real external users; changing registrar delegation requires an existing domain you control. |
| 48 | [Close the private administrator-entry gap](../labs/lab-48-close-the-private-administrator-entry-gap/README.md) | B/C | Disposable Linux VM, verified credentials, supported region/SKU and Bastion eligibility. Prefer Developer when suitable; inspect a paid tier estimate before choosing it. |
| 49 | [Collect the guest evidence an activity log cannot show](../labs/lab-49-collect-the-guest-evidence-an-activity-log-cannot-show/README.md) | B | Disposable Linux VM, minimal workspace, Azure Monitor Agent and supported data collection rule/association; approved ingestion and retention settings. |
| 50 | [Choose the right vault and verify the restore](../labs/lab-50-choose-the-right-vault-and-verify-the-restore/README.md) | C | Reviewed Backup vault/Recovery Services support matrix, a small supported workload, required service identity roles and an acceptable retention/cleanup cost plan. |
| 51 | [Independent operations incident exercise](../labs/lab-51-independent-operations-incident-exercise/README.md) | B | Sanitized templates, access matrix, documented remaining allowance, synthetic proof data and the preceding lab records. Choose one compute option only. |
| 52 | [Readiness review and targeted repeat plan](../labs/lab-52-readiness-review-and-targeted-repeat-plan/README.md) | A | Current official study guide, saved lab evidence and Microsoft practice assessment. No additional Azure estate required. |
