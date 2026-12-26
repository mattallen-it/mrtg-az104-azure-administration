# Lab 30 — Joiner, mover, leaver across services

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Validated](https://img.shields.io/badge/Status-Validated-2E7D32)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Evidence gallery](screenshots/README.md) · [Cost ledger](../../docs/cost-ledger.md)

**Published evidence:** 31 screenshots · [Checksums](SHA256SUMS.txt).

## Outcome

**Validated a synthetic employee’s Finance → HR → leaver lifecycle across Microsoft Entra groups, Azure resource permissions and Blob data permissions.** Alex read Finance data while HR listing was denied, then read HR data while Finance listing was denied after a manual group transfer. Offboarding disabled the account, removed its memberships and successfully invoked session revocation; a fresh sign-in failed with error **50057**.

Execution and cleanup ran December 4, 2026, America/Chicago. The lab resource group and department groups were removed; Alex remained in Deleted users. The December 5 review shows below USD 0.01 posted December usage for the lab group; final billing, credit application and cash spend remain unverified.

## Business problem

A new employee needs access to their department’s data. A transfer must remove previous access while granting the new access, and a departure must block new sign-ins and remove entitlements. Validate actual permitted and denied operations rather than treating a changed department attribute or configured role as proof of access.

## Environment and decisions

| Component | Configuration / scope |
|---|---|
| Resource group | `rg-mrtg-lab30-jml`, East US |
| Tags | Environment=Lab; Project=MRTG-AZ104-Administration; Lab=Lab-30; Owner=MRTG-Cloud-Operations |
| Storage | `stmrtglab30jml01`, StorageV2, Standard LRS, Hot |
| Containers | `finance` and `hr-data`, both Private |
| Synthetic employee | Lab30 Alex Morgan, cloud-created Member, initially enabled; no administrator role or license assigned at creation |
| Department groups | `sg-mrtg-lab30-finance` and `sg-mrtg-lab30-hr`; manually managed assigned security-group design |
| Portal navigation | Reader assigned to both groups at storage-account scope |
| Finance data | Storage Blob Data Reader assigned to Finance group at `finance` container scope |
| HR data | Storage Blob Data Reader assigned to HR group at `hr-data` container scope |
| Preparation administrator | MRTG Cloud Operations: inherited subscription Owner; temporary Storage Blob Data Contributor at this storage account |
| Authentication | Microsoft Entra user account for both preparation and Alex’s data tests; Shared Key and anonymous access disabled |
| Transport / network | HTTPS required, minimum TLS 1.2; public network access from all networks, no private endpoint |
| Data protection | Blob/container soft delete seven days; versioning, change feed, point-in-time restore and immutability disabled |
| Other settings | Microsoft-managed encryption; hierarchical namespace, SFTP, NFS and cross-tenant replication disabled; Defender for Storage disabled |

Reader authorizes resource discovery/navigation; it does not grant Blob data reads. Department data roles were kept at container scope. Administrator data access was broader for fixture preparation and was not presented as the employee’s access. No new Entra Premium license or trial, dynamic user groups, PIM or Lifecycle Workflows were used.

## Work performed

1. Created the tagged resource group and synthetic employee with Finance Analyst / Finance attributes and no initial memberships or administrative roles.
2. Created the two department groups, added Alex only to Finance and left HR empty.
3. Created the Standard LRS storage account with identity-based authorization settings, then granted the administrator account-scoped Blob Data Contributor for fixture preparation.
4. Created the two private containers and uploaded `finance-proof.txt` (63 B) and `hr-proof.txt` (58 B). Each contains a one-line department-specific MRTG Lab 30 verification message and explicitly synthetic data.
5. Assigned each department group Blob Data Reader on its own container and Reader on the storage account.
6. Used a separate Alex browser session to read the Finance fixture and observe HR data-list denial.
7. Removed Alex from Finance, added Alex to HR, and changed the profile attributes to HR Analyst / HR. Existing group role assignments stayed in place. After a fresh sign-in, HR fixture reading succeeded and Finance data listing was denied.
8. Disabled Alex, revoked sessions and removed the HR membership. Confirmed zero memberships, attempted a fresh InPrivate sign-in and correlated the generic account-locked message with Azure Portal error 50057 in the sign-in log.
9. Deleted the lab groups and user, then checked the resource-group deletion in the subscription’s Resource groups list.

## Validation results

| Test | Observed result | Supporting capture |
|---|---|---|
| Initial identity | Enabled Member, zero groups, directory roles and licenses | [Created user](screenshots/lab30-joiner-user-created.png) |
| Joiner membership | Alex sole Finance member; HR empty | [Finance membership](screenshots/lab30-finance-members-joiner.png), [HR empty](screenshots/lab30-hr-members-empty.png) |
| Joiner Finance read | Fixture contents displayed as Alex using Entra authentication | [Allowed read](screenshots/lab30-joiner-finance-read-allowed.png) |
| Joiner HR listing | Explicit authorization failure | [Denied listing](screenshots/lab30-joiner-hr-read-denied.png) |
| Mover membership / profile | Finance empty, Alex sole HR member; HR Analyst / HR | [Finance](screenshots/lab30-mover-finance-members-empty.png), [HR](screenshots/lab30-mover-hr-member-added.png), [profile](screenshots/lab30-mover-user-properties.png) |
| Mover HR read | HR fixture contents displayed as Alex using Entra authentication | [Allowed read](screenshots/lab30-mover-hr-read-allowed.png) |
| Mover Finance listing | Explicit authorization failure | [Denied listing](screenshots/lab30-mover-finance-read-denied.png) |
| Leaver account / memberships | Disabled, zero memberships; HR empty | [Disabled account](screenshots/lab30-leaver-account-disabled.png), [HR empty](screenshots/lab30-leaver-hr-members-empty.png) |
| Session-revocation request | Portal success notification | [Revocation](screenshots/lab30-leaver-sessions-revoked.png) |
| Fresh leaver sign-in | Rejected; Azure Portal log failure 50057 at 7:37:38 PM local | [Sign-in message](screenshots/lab30-leaver-signin-blocked.png), [redacted log](screenshots/lab30-leaver-signin-log-50057.png) |
| Resource cleanup | No matching lab group in selected subscription; directory groups absent; Alex in Deleted users | [Azure group](screenshots/lab30-cleanup-resource-group-absent.png), [directory groups](screenshots/lab30-cleanup-groups-absent.png), [deleted user](screenshots/lab30-cleanup-user-deleted.png) |

The denied operations were container data-list requests. A separate direct known-blob GET denial, employee write/delete denial and existing-token replay after offboarding were not tested. Viewing a fixture in the portal’s Edit tab establishes a read; it does not establish successful write authorization.

## Troubleshooting and lessons

- **Container naming:** `hr` was rejected because the name was too short; `hr-data` was used throughout the executed test.
- **Reader selection:** Storage Blob Data Reader and ordinary Reader were distinguished in the portal. The exact Reader entry was found in Job function roles with General category; both groups’ account-scoped assignments were subsequently verified. No confirmed filter defect is claimed.
- **Management versus data permissions:** The administrator had inherited Owner but received a separate Blob data role because Shared Key access was disabled. Alex’s positive and negative tests used Entra user authentication.
- **Attributes versus entitlements:** Changing Department recorded the organizational move; manual group membership changes drove the configured access change. This was not a dynamic-membership or automated provisioning test.
- **Offboarding message:** The sign-in page used generic locked-account wording. The later 50057 record supports disabled-account attribution; this was not reported as password lockout. Session-revocation success does not prove immediate rejection of every existing token.
- **Cleanup evidence:** An intermediate search for the resource-group name inside that group’s resource list hid resources and did not prove deletion. It is excluded from the supplied evidence package. The final main Resource groups search supplies the absence check.
- **Inherited access:** An Unknown Contributor at subscription scope appeared in IAM. It was left unchanged and was not resolved or audited as part of this lab.

## Cleanup and costs

`rg-mrtg-lab30-jml` was absent from the final subscription-filtered Resource groups list. The storage account, containers and account/container-scoped lab assignments were contained in that deleted resource group; no separate post-deletion child inventory was supplied. Both lab groups were removed. Alex appeared in Deleted users with a December 4 deletion time and a displayed scheduled permanent-deletion time of January 3, 2027, 7:46 PM local; permanent deletion was not verified.

The existing administrator, subscription and unrelated resources were retained. Subscription-wide inherited roles were not modified. Budget configuration was not revalidated. No separately purchased user license or trial was introduced.

One small Standard LRS Blob account was deployed; no numeric session estimate was supplied. The [December 5 cost review](screenshots/lab30-cost-review-2026-12-05.png) shows December 2026 Actual cost **below USD 0.01**, filtered to rg-mrtg-lab30-jml: Storage below USD 0.01 and Bandwidth USD 0.00; East US and the subscription breakdown also show below USD 0.01. This is a rounded posted snapshot, not an exact zero or final invoice. Credit application, cash spend and final billing remain unverified. Budget: None in this billing view does not establish the absence of a subscription budget. See the [cost ledger](../../docs/cost-ledger.md).

## Evidence and limits

The [gallery](screenshots/README.md) contains **31 reviewed screenshots**, including two author-redacted replacements. The original exposed Object ID images are excluded. [SHA256SUMS.txt](SHA256SUMS.txt) records the bytes of the prepared images. The original fixture files, credentials, tokens and identity exports are not included; fixture content and sizes are visible in the portal captures. Group creation properties were guided during execution; membership and Azure role assignments have direct readback evidence, but a separate group-type/property capture was not supplied.

![Alex reads the HR proof file after moving departments](screenshots/lab30-mover-hr-read-allowed.png)

This demonstrates manual lifecycle administration across Entra groups, Azure management authorization and Blob data authorization. It does not demonstrate SaaS/SCIM provisioning, Microsoft 365 workload access, automated Lifecycle Workflows, dynamic groups, PIM, a Conditional Access policy, minimum administrator privilege, immediate universal token invalidation or regulatory compliance. The leaver test establishes a blocked fresh sign-in; it does not independently exercise Blob reads with an existing token after account disablement.

References: [Blob data-role assignment and portal Reader requirements](https://learn.microsoft.com/en-us/azure/storage/blobs/assign-azure-role-data-access) · [Error 50057](https://learn.microsoft.com/en-us/troubleshoot/azure/entra/entra-id/app-integration/error-code-aadsts50057-user-account-is-disabled) · [Revoke user access](https://learn.microsoft.com/en-us/entra/identity/users/users-revoke-access).

[← Lab 29](../lab-29-regional-recovery-exercise/README.md) · [All labs](../../docs/progress.md) · [Lab 31 →](../lab-31-mrtg-azure-operations-capstone/README.md)
