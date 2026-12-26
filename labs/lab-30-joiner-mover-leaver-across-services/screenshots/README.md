# Lab 30 — Evidence gallery

[Lab results](../README.md) · [Portfolio](../../../README.md) · [All labs](../../../docs/progress.md) · [Cost ledger](../../../docs/cost-ledger.md)

[Image checksums](../SHA256SUMS.txt)

**31 published screenshots.**

## Screenshot index

| Screenshot | Observation and scope |
|---|---|
| [lab30-admin-blob-data-contributor.png](lab30-admin-blob-data-contributor.png) | Administrator has Storage Blob Data Contributor at this storage account; inherited Owner and unresolved Unknown Contributor are separate assignments. |
| [lab30-cleanup-groups-absent.png](lab30-cleanup-groups-absent.png) | Directory All groups shows zero results after lab-group deletion; no permanent-deletion claim. |
| [lab30-cleanup-resource-group-absent.png](lab30-cleanup-resource-group-absent.png) | Final subscription-filtered Resource groups list has no matching rg-mrtg-lab30-jml. This supersedes an earlier misleading resource-name filter inside the group. |
| [lab30-cleanup-user-deleted.png](lab30-cleanup-user-deleted.png) | Alex appears in Deleted users; deletion December 4, with scheduled permanent deletion January 3, 2027. Permanent deletion not verified. |
| [lab30-department-containers-created.png](lab30-department-containers-created.png) | finance and hr-data are Private; the system $logs container is also visible. |
| [lab30-department-storage-reader.png](lab30-department-storage-reader.png) | Both department groups have Reader at storage-account scope; no account-wide Blob data role for either group is shown. |
| [lab30-finance-container-reader.png](lab30-finance-container-reader.png) | Finance group has Storage Blob Data Reader at finance container scope; administrator data role inherited from the account. |
| [lab30-finance-members-joiner.png](lab30-finance-members-joiner.png) | Author-redacted replacement: Alex is the sole Finance member; Object ID masked. |
| [lab30-finance-proof-uploaded.png](lab30-finance-proof-uploaded.png) | finance-proof.txt present, 63 B; administrator browsing uses Microsoft Entra user account authentication. |
| [lab30-hr-container-reader.png](lab30-hr-container-reader.png) | HR group has Storage Blob Data Reader at hr-data container scope. |
| [lab30-hr-members-empty.png](lab30-hr-members-empty.png) | HR group empty before the mover stage. |
| [lab30-hr-proof-uploaded.png](lab30-hr-proof-uploaded.png) | hr-proof.txt present, 58 B; administrator browsing uses Microsoft Entra user account authentication. |
| [lab30-joiner-finance-read-allowed.png](lab30-joiner-finance-read-allowed.png) | Alex reads the Finance fixture contents using Microsoft Entra authentication; this does not establish write permission. |
| [lab30-joiner-hr-read-denied.png](lab30-joiner-hr-read-denied.png) | Alex receives an authorization error for listing hr-data; an empty display after the error does not mean the container is empty. |
| [lab30-joiner-user-created.png](lab30-joiner-user-created.png) | Synthetic Member account enabled, with zero memberships, assigned directory roles and licenses at creation. |
| [lab30-joiner-user-review.png](lab30-joiner-user-review.png) | Creation review: Finance Analyst, Finance, enabled and no initial assignments; password masked. Review is not creation proof. |
| [lab30-leaver-account-disabled.png](lab30-leaver-account-disabled.png) | Disabled account and zero group memberships after offboarding. |
| [lab30-leaver-hr-members-empty.png](lab30-leaver-hr-members-empty.png) | HR group empty after Alex removal. |
| [lab30-leaver-sessions-revoked.png](lab30-leaver-sessions-revoked.png) | Success notification confirms the session-revocation operation, not immediate invalidation of every existing access token. |
| [lab30-leaver-signin-blocked.png](lab30-leaver-signin-blocked.png) | Fresh InPrivate sign-in rejected with generic account-locked wording; correlate with 50057 in the sign-in log. |
| [lab30-leaver-signin-log-50057.png](lab30-leaver-signin-log-50057.png) | Author-redacted replacement: Azure Portal failure at 7:37:38 PM local with 50057, after earlier successes; user Object ID filter value and IP fields masked. |
| [lab30-mover-finance-members-empty.png](lab30-mover-finance-members-empty.png) | Finance group empty after Alex removal. |
| [lab30-mover-finance-read-denied.png](lab30-mover-finance-read-denied.png) | Alex receives an authorization error for listing Finance after the move, using Entra authentication. |
| [lab30-mover-hr-member-added.png](lab30-mover-hr-member-added.png) | Alex is the sole HR member after the move. |
| [lab30-mover-hr-read-allowed.png](lab30-mover-hr-read-allowed.png) | Alex reads HR fixture contents using Entra authentication after the move. |
| [lab30-mover-user-properties.png](lab30-mover-user-properties.png) | Job title HR Analyst, department HR and account enabled Yes; attributes are separate from assigned group membership. |
| [lab30-resource-group-created.png](lab30-resource-group-created.png) | East US lab group created, four tags displayed and no resources at this initial check. |
| [lab30-storage-created.png](lab30-storage-created.png) | StorageV2 Standard LRS provisioning Succeeded; Hot, anonymous/key access disabled, HTTPS and TLS 1.2, public networking enabled. |
| [lab30-storage-review-security.png](lab30-storage-review-security.png) | Predeployment security, Microsoft-managed encryption and tags review; no Defender for Storage deployment. |
| [lab30-storage-review-settings.png](lab30-storage-review-settings.png) | Predeployment Standard LRS, Hot, networking and seven-day soft-delete settings review. |
| [lab30-cost-review-2026-12-05.png](lab30-cost-review-2026-12-05.png) | December 5 review: December 2026 filtered to the Lab 30 group; Actual and Storage below USD 0.01, Bandwidth USD 0.00; final billing unverified. |

## Capture notes

Execution and cleanup: December 4, 2026, America/Chicago. Two author-redacted replacements mask Alex’s Object ID: the Finance joiner membership and 50057 sign-in log. Their unredacted ZIP originals are excluded. The replacement uploads were encoded as PNG without changing their decoded pixels. All other PNGs retain the supplied archive bytes. The separate December 5 cost follow-up shows below USD 0.01 posted usage; it was encoded as PNG without changing decoded pixels. No original fixture files or identity export was supplied.

| Screenshot | Capture note |
|---|---|
| [lab30-admin-blob-data-contributor.png](lab30-admin-blob-data-contributor.png) | Administrator has Storage Blob Data Contributor at this storage account; inherited Owner and unresolved Unknown Contributor are separate assignments. |
| [lab30-cleanup-groups-absent.png](lab30-cleanup-groups-absent.png) | Directory All groups shows zero results after lab-group deletion; no permanent-deletion claim. |
| [lab30-cleanup-resource-group-absent.png](lab30-cleanup-resource-group-absent.png) | Final subscription-filtered Resource groups list has no matching rg-mrtg-lab30-jml. This supersedes an earlier misleading resource-name filter inside the group. |
| [lab30-cleanup-user-deleted.png](lab30-cleanup-user-deleted.png) | Alex appears in Deleted users; deletion December 4, with scheduled permanent deletion January 3, 2027. Permanent deletion not verified. |
| [lab30-department-containers-created.png](lab30-department-containers-created.png) | finance and hr-data are Private; the system $logs container is also visible. |
| [lab30-department-storage-reader.png](lab30-department-storage-reader.png) | Both department groups have Reader at storage-account scope; no account-wide Blob data role for either group is shown. |
| [lab30-finance-container-reader.png](lab30-finance-container-reader.png) | Finance group has Storage Blob Data Reader at finance container scope; administrator data role inherited from the account. |
| [lab30-finance-members-joiner.png](lab30-finance-members-joiner.png) | Author-redacted replacement: Alex is the sole Finance member; Object ID masked. |
| [lab30-finance-proof-uploaded.png](lab30-finance-proof-uploaded.png) | finance-proof.txt present, 63 B; administrator browsing uses Microsoft Entra user account authentication. |
| [lab30-hr-container-reader.png](lab30-hr-container-reader.png) | HR group has Storage Blob Data Reader at hr-data container scope. |
| [lab30-hr-members-empty.png](lab30-hr-members-empty.png) | HR group empty before the mover stage. |
| [lab30-hr-proof-uploaded.png](lab30-hr-proof-uploaded.png) | hr-proof.txt present, 58 B; administrator browsing uses Microsoft Entra user account authentication. |
| [lab30-joiner-finance-read-allowed.png](lab30-joiner-finance-read-allowed.png) | Alex reads the Finance fixture contents using Microsoft Entra authentication; this does not establish write permission. |
| [lab30-joiner-hr-read-denied.png](lab30-joiner-hr-read-denied.png) | Alex receives an authorization error for listing hr-data; an empty display after the error does not mean the container is empty. |
| [lab30-joiner-user-created.png](lab30-joiner-user-created.png) | Synthetic Member account enabled, with zero memberships, assigned directory roles and licenses at creation. |
| [lab30-joiner-user-review.png](lab30-joiner-user-review.png) | Creation review: Finance Analyst, Finance, enabled and no initial assignments; password masked. Review is not creation proof. |
| [lab30-leaver-account-disabled.png](lab30-leaver-account-disabled.png) | Disabled account and zero group memberships after offboarding. |
| [lab30-leaver-hr-members-empty.png](lab30-leaver-hr-members-empty.png) | HR group empty after Alex removal. |
| [lab30-leaver-sessions-revoked.png](lab30-leaver-sessions-revoked.png) | Success notification confirms the session-revocation operation, not immediate invalidation of every existing access token. |
| [lab30-leaver-signin-blocked.png](lab30-leaver-signin-blocked.png) | Fresh InPrivate sign-in rejected with generic account-locked wording; correlate with 50057 in the sign-in log. |
| [lab30-leaver-signin-log-50057.png](lab30-leaver-signin-log-50057.png) | Author-redacted replacement: Azure Portal failure at 7:37:38 PM local with 50057, after earlier successes; user Object ID filter value and IP fields masked. |
| [lab30-mover-finance-members-empty.png](lab30-mover-finance-members-empty.png) | Finance group empty after Alex removal. |
| [lab30-mover-finance-read-denied.png](lab30-mover-finance-read-denied.png) | Alex receives an authorization error for listing Finance after the move, using Entra authentication. |
| [lab30-mover-hr-member-added.png](lab30-mover-hr-member-added.png) | Alex is the sole HR member after the move. |
| [lab30-mover-hr-read-allowed.png](lab30-mover-hr-read-allowed.png) | Alex reads HR fixture contents using Entra authentication after the move. |
| [lab30-mover-user-properties.png](lab30-mover-user-properties.png) | Job title HR Analyst, department HR and account enabled Yes; attributes are separate from assigned group membership. |
| [lab30-resource-group-created.png](lab30-resource-group-created.png) | East US lab group created, four tags displayed and no resources at this initial check. |
| [lab30-storage-created.png](lab30-storage-created.png) | StorageV2 Standard LRS provisioning Succeeded; Hot, anonymous/key access disabled, HTTPS and TLS 1.2, public networking enabled. |
| [lab30-storage-review-security.png](lab30-storage-review-security.png) | Predeployment security, Microsoft-managed encryption and tags review; no Defender for Storage deployment. |
| [lab30-storage-review-settings.png](lab30-storage-review-settings.png) | Predeployment Standard LRS, Hot, networking and seven-day soft-delete settings review. |
| [lab30-cost-review-2026-12-05.png](lab30-cost-review-2026-12-05.png) | December 5 review: December 2026 filtered to the Lab 30 group; Actual and Storage below USD 0.01, Bandwidth USD 0.00; final billing unverified. |

### Screenshots

#### lab30-admin-blob-data-contributor

Administrator has Storage Blob Data Contributor at this storage account; inherited Owner and unresolved Unknown Contributor are separate assignments.

![admin blob data contributor](lab30-admin-blob-data-contributor.png)

#### lab30-cleanup-groups-absent

Directory All groups shows zero results after lab-group deletion; no permanent-deletion claim.

![cleanup groups absent](lab30-cleanup-groups-absent.png)

#### lab30-cleanup-resource-group-absent

Final subscription-filtered Resource groups list has no matching rg-mrtg-lab30-jml. This supersedes an earlier misleading resource-name filter inside the group.

![cleanup resource group absent](lab30-cleanup-resource-group-absent.png)

#### lab30-cleanup-user-deleted

Alex appears in Deleted users; deletion December 4, with scheduled permanent deletion January 3, 2027. Permanent deletion not verified.

![cleanup user deleted](lab30-cleanup-user-deleted.png)

#### lab30-department-containers-created

finance and hr-data are Private; the system $logs container is also visible.

![department containers created](lab30-department-containers-created.png)

#### lab30-department-storage-reader

Both department groups have Reader at storage-account scope; no account-wide Blob data role for either group is shown.

![department storage reader](lab30-department-storage-reader.png)

#### lab30-finance-container-reader

Finance group has Storage Blob Data Reader at finance container scope; administrator data role inherited from the account.

![finance container reader](lab30-finance-container-reader.png)

#### lab30-finance-members-joiner

Author-redacted replacement: Alex is the sole Finance member; Object ID masked.

![finance members joiner](lab30-finance-members-joiner.png)

#### lab30-finance-proof-uploaded

finance-proof.txt present, 63 B; administrator browsing uses Microsoft Entra user account authentication.

![finance proof uploaded](lab30-finance-proof-uploaded.png)

#### lab30-hr-container-reader

HR group has Storage Blob Data Reader at hr-data container scope.

![hr container reader](lab30-hr-container-reader.png)

#### lab30-hr-members-empty

HR group empty before the mover stage.

![hr members empty](lab30-hr-members-empty.png)

#### lab30-hr-proof-uploaded

hr-proof.txt present, 58 B; administrator browsing uses Microsoft Entra user account authentication.

![hr proof uploaded](lab30-hr-proof-uploaded.png)

#### lab30-joiner-finance-read-allowed

Alex reads the Finance fixture contents using Microsoft Entra authentication; this does not establish write permission.

![joiner finance read allowed](lab30-joiner-finance-read-allowed.png)

#### lab30-joiner-hr-read-denied

Alex receives an authorization error for listing hr-data; an empty display after the error does not mean the container is empty.

![joiner hr read denied](lab30-joiner-hr-read-denied.png)

#### lab30-joiner-user-created

Synthetic Member account enabled, with zero memberships, assigned directory roles and licenses at creation.

![joiner user created](lab30-joiner-user-created.png)

#### lab30-joiner-user-review

Creation review: Finance Analyst, Finance, enabled and no initial assignments; password masked. Review is not creation proof.

![joiner user review](lab30-joiner-user-review.png)

#### lab30-leaver-account-disabled

Disabled account and zero group memberships after offboarding.

![leaver account disabled](lab30-leaver-account-disabled.png)

#### lab30-leaver-hr-members-empty

HR group empty after Alex removal.

![leaver hr members empty](lab30-leaver-hr-members-empty.png)

#### lab30-leaver-sessions-revoked

Success notification confirms the session-revocation operation, not immediate invalidation of every existing access token.

![leaver sessions revoked](lab30-leaver-sessions-revoked.png)

#### lab30-leaver-signin-blocked

Fresh InPrivate sign-in rejected with generic account-locked wording; correlate with 50057 in the sign-in log.

![leaver signin blocked](lab30-leaver-signin-blocked.png)

#### lab30-leaver-signin-log-50057

Author-redacted replacement: Azure Portal failure at 7:37:38 PM local with 50057, after earlier successes; user Object ID filter value and IP fields masked.

![leaver signin log 50057](lab30-leaver-signin-log-50057.png)

#### lab30-mover-finance-members-empty

Finance group empty after Alex removal.

![mover finance members empty](lab30-mover-finance-members-empty.png)

#### lab30-mover-finance-read-denied

Alex receives an authorization error for listing Finance after the move, using Entra authentication.

![mover finance read denied](lab30-mover-finance-read-denied.png)

#### lab30-mover-hr-member-added

Alex is the sole HR member after the move.

![mover hr member added](lab30-mover-hr-member-added.png)

#### lab30-mover-hr-read-allowed

Alex reads HR fixture contents using Entra authentication after the move.

![mover hr read allowed](lab30-mover-hr-read-allowed.png)

#### lab30-mover-user-properties

Job title HR Analyst, department HR and account enabled Yes; attributes are separate from assigned group membership.

![mover user properties](lab30-mover-user-properties.png)

#### lab30-resource-group-created

East US lab group created, four tags displayed and no resources at this initial check.

![resource group created](lab30-resource-group-created.png)

#### lab30-storage-created

StorageV2 Standard LRS provisioning Succeeded; Hot, anonymous/key access disabled, HTTPS and TLS 1.2, public networking enabled.

![storage created](lab30-storage-created.png)

#### lab30-storage-review-security

Predeployment security, Microsoft-managed encryption and tags review; no Defender for Storage deployment.

![storage review security](lab30-storage-review-security.png)

#### lab30-storage-review-settings

Predeployment Standard LRS, Hot, networking and seven-day soft-delete settings review.

![storage review settings](lab30-storage-review-settings.png)

#### lab30-cost-review-2026-12-05

![Lab 30 December posted cost below USD 0.01](lab30-cost-review-2026-12-05.png)
