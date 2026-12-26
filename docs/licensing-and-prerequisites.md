# Licensing and service prerequisites

## Decision

**Series baseline: retain Entra Free; do not purchase paid Entra or Microsoft 365 user licenses or activate trials for this series.** Lab 06 validated administrator-assisted password recovery, password-change and sign-in evidence, audit review, and active-user cleanup using this baseline. The original live end-user SSPR exercise requires an eligible license. This is a review of all 32 current README scopes, not a guarantee for implementations that have not yet been designed.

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
