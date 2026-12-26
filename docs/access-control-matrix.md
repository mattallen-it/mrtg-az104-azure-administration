# Access-control matrix

**Status: subscription Owner inheritance observed; scoped Reader and Contributor tests validated in Lab 04; manual least-privilege remediation validated in Lab 07.**

## Observed administration access

| Identity | Role | Assignment source | Observed scope | Evidence |
|---|---|---|---|---|
| MRTG Cloud Operations | Owner | Subscription | Lab 02 Operations and Security resource groups, inherited | [Lab 02](../labs/lab-02-resource-organization-and-management-hierarchy/README.md); retained IAM capture covers Operations |

Both temporary groups were subsequently deleted. Lab 02 created no role assignments. The administrator reported that the inherited Owner role remained visible while the Security group's `Owner` tag was removed; no separate comparison capture was retained. This metadata check does not validate least-privilege access or a denied operation.

## Observed directory lifecycle

[Lab 03](../labs/lab-03-employee-and-contractor-lifecycle/README.md) demonstrated assigned security-group membership changes without attaching Azure RBAC or application permissions.

| Identity | Initial groups | Transfer/offboarding result | Cleanup |
|---|---|---|---|
| MRTG Lab Employee | Employees, Operations | Employees, Security; Operations removed | Active identity removed; permanent deletion operator-confirmed |
| MRTG Lab Contractor | Contractors, Operations | Disabled; no group memberships before deletion | Recoverable deletion captured; permanent deletion operator-confirmed |

Groups used the `MRTG-AZ104-` prefix and were deleted afterward. Session revocation for both users was operator-confirmed, not tested against an active application session. No fresh sign-in denial, application authorization, or Azure RBAC test was captured.

## Lab 04 — Scoped administration

Two synthetic Member users each belonged to one assigned security group. [Lab 04](../labs/lab-04-scoped-administration/README.md) captured their Azure RBAC assignments **at the Operations resource-group scope**, along with allowed and denied operations. The separate Security resource group had no Lab 04 assignment; the Operator received a 401 there.

| Test identity via security group | Azure role | Scope | Allowed observation | Denied observation | Cleanup |
|---|---|---|---|---|---|
| MRTG Lab Reader via `MRTG-AZ104-Lab04-Readers` | Reader | Operations resource group | Tags visible | Saving changed `Environment` tag returned `AuthorizationFailed`; original value persisted | Group and resource group absent from filtered cleanup lists; user absent from active list; role removal operator-confirmed |
| MRTG Lab Operator via `MRTG-AZ104-Lab04-Operators` | Contributor | Operations resource group | `Environment` changed to `Test`, then restored to `Lab` | Security group overview returned 401; **Add role assignment** disabled in Operations IAM | Group and resource group absent from filtered cleanup lists; user absent from active list; role removal operator-confirmed |

The Reader rejection screenshot identifies `lab04.reader` in the portal header. The inherited subscription Owner entry belongs to the administrator, not either test group. Cleanup captures do not establish permanent user deletion or independently show removal of each role assignment.

## Lab 06 — Administrator-assisted recovery

| Identity | Observed operation | Evidence and boundary |
|---|---|---|
| Existing lab administrator | Reset the synthetic cloud-only Member's password successfully | [Lab 06](../labs/lab-06-password-recovery-and-licensing/README.md); reset confirmation and successful audit event with named target; minimum role not separately tested |
| MRTG Lab06 Recovery User | Initial sign-in, required password change, and recovered sign-in | Account-page captures and successful password-change audit event; screenshots do not independently prove the submitted secret or session freshness |

No added group or role assignments were shown at creation. The recovery account was removed from active users; permanent deletion was not verified. SSPR, MFA reset, session-revocation enforcement, and application authorization were not tested.

## Lab 07 — Manual access review

| Identity via group | Business need | Finding and correction | Validation | Cleanup |
|---|---|---|---|---|
| MRTG Lab07 Review User via `MRTG-Lab07-Reviewers` | Read the temporary review resource group | Contributor exceeded the need; removed and replaced with Reader at resource-group scope | Check access showed group-derived Reader; reviewer loaded Overview; tag save returned AuthorizationFailed | Group role removed before resource-group deletion; group absent from search and user absent from active list |

[Lab 07](../labs/lab-07-access-review-and-cost-review/README.md) distinguishes the group's administrator owner from its sole reviewer member. The existing subscription Owner remained inherited. No automated Entra Access Reviews, PIM, data-plane authorization, or post-removal session enforcement was tested.

## Lab 12 — Managed identity and network access

| Identity | Role and scope | Observed result | Evidence limit |
|---|---|---|---|
| MRTG Cloud Operations | Subscription Owner; Storage Blob Data Contributor at storage-account scope | Entra-authenticated blob upload/read baseline; home portal later returned 403 under network restrictions | Network rejection does not prove a missing RBAC permission |
| `vm-mrtg-lab12-client` system-assigned managed identity | Storage Blob Data Reader on `lab12-evidence` container | IMDS-issued token used for HTTP 200 blob reads through service endpoint and private endpoint | No write-denial, other-container or role-removal enforcement test |

[Lab 12](../labs/lab-12-private-access-and-administrator-entry/README.md) separated identity authorization from network reachability. The final read succeeded with public network access disabled and private DNS resolving to `10.120.20.4`. The lab resource group was deleted after validation.

## Lab 13 — Administrator storage transfers

| Identity | Role and scope | Observed result | Evidence limit |
|---|---|---|---|
| MRTG Cloud Operations (Guest) | Storage Blob Data Contributor at `stmrtglab131101` storage-account scope | Three synthetic blobs uploaded with portal authentication explicitly showing Microsoft Entra user account; downloaded files ultimately matched local SHA-256 hashes | Role review and successful operations captured; no separate post-assignment IAM capture, write-denial, revocation or other-identity test |

[Lab 13](../labs/lab-13-storage-baseline-and-transfer/README.md) used disabled account-key access and disabled anonymous blob access. The data role covered the temporary account rather than one container; this was an administrator transfer exercise, not a read-only boundary test. The resource group was removed.

## Proposed additional data access

| Identity | Business need | Proposed role | Proposed scope | Expected allowed action | Expected denied action | Actual/evidence |
|---|---|---|---|---|---|---|
| MRTG-AZ104-Document-Readers | Read synthetic documents | Storage Blob Data Reader | One test container | Read a known blob | Upload or delete a blob | Pending |


The proposed document-reader group above has not been assigned or tested. The workload managed-identity read was tested separately in Lab 12. Contributor is broad; its suitability depends on the workload operation. Future results must distinguish management-plane roles from storage data access.

## Lab 16 — Department file access validated

| Identity or path | Share-level permission | Folder permission | Observed operation |
|---|---|---|---|
| `MRTG\lab16.finance` via `GG-Lab16-Finance` | Default Storage File Data SMB Share Contributor | Root Read/Execute; Finance Modify | Finance seed read and file create/readback succeeded; HR seed read denied |
| `MRTG\lab16.hr` via `GG-Lab16-HR` | Same default permission | Root Read/Execute; HR Modify | HR seed read and file create/readback succeeded; Finance seed read denied |
| Administrator with storage key | Administrative bootstrap | Applied root and folder ACLs | Setup only; not used as explicit credentials in department tests |
| Initial portal access-key session | Administrative access | Not a per-user boundary test | Share-snapshot recovery and visual content check |

[Lab 16](../labs/lab-16-department-file-access-and-the-ad-bridge/README.md) rebuilt storage with AD DS registration in `mrtg.local`. Both users obtained AES-256 CIFS Kerberos tickets from MRTG-DC02 and reached the private endpoint at `10.160.1.4` over P2S VPN. Certificate-based VPN admission and domain-user file authentication are distinct controls. The department groups also received CLIENT01 local Remote Desktop Users membership for sign-in; this did not grant local administrator rights.

Default share permission applied to authenticated identities; Windows folder ACLs enforced the department boundary. No department-specific Azure RBAC assignment or Entra identity synchronization was tested. Cross-folder write/delete, ACL changes and permission-revocation enforcement were not separately tested. Azure resources, the temporary hosts entry and the storage AD computer object were removed. Local department identities/groups and client RDP memberships were retained.

## Lab 18 — Deployment management plane

| Identity or control | Observed operation | Evidence and boundary |
|---|---|---|
| Existing lab administrator in Cloud Shell | Created/deleted the lab group; deployed NSG, VNet and storage; read configuration and outputs | [Lab 18](../labs/lab-18-reproducible-mrtg-deployment/README.md); no new role assignment, deployment identity or minimum-role/denied-permission test |
| Storage security configuration | Public network, Shared Key and anonymous blob access disabled; HTTPS and TLS 1.2 read back | Configuration only; no private endpoint or data-plane authentication test |
| Resource-provider validation | NSG priority 99 rejected; existing priority 1000 read back | Input validation, not an identity authorization denial or partial-deployment rollback |

The subscription administrator role baseline was not independently re-audited for this exercise. The rebuild adds matching outputs, source checksums and a no-change plan; explicit security readbacks were captured before rebuild. The disposable group was removed. No Lab 18 least-privilege, credential rotation or revocation claim is made.

## Lab 19 — Workload identity and OS sign-in

| Identity or control | Role or scope | Observed behavior | Boundary |
|---|---|---|---|
| Administrator in Cloud Shell | Temporary Storage Blob Data Contributor at the new storage-account scope | Created both private containers and known fixture blobs with Entra login; exact bootstrap assignment deleted; matching role count 0 | Removal covers that data-role assignment, not all administrator access; fresh-token administrator denial not tested |
| VM system-assigned identity | Storage Blob Data Reader only on `lab19-readable` | Permitted blob GET 200, attempted blob PUT 403 and known restricted-container GET 403; both denials reported AuthorizationPermissionMismatch; final permitted GET 200 | Container read boundary tested; no VM role-revocation or every-operation test |
| Local Linux `azureuser` | SSH public-key OS account | Server fingerprint comparison, successful whoami and expected hostname; guest filesystem work | Independent of managed identity; no Entra OS login |
| Storage firewall | Default Deny, bypass None, one subnet and zero IP rules; public network Enabled | Allowed VM subnet uses Microsoft.Storage service endpoint for authenticated requests | Network admission is separate from data authorization; no private endpoint or outside-source firewall denial test |
| Temporary direct SSH entry | My IP source selection, TCP 22 to VM /32, priority 120 | Successful fallback SSH; key path later removed | Published rule image is pre-save with source CIDR omitted; final effective rule and external-source denial not independently captured |
| Bastion Developer | Provisioning succeeded; candidate source exception attempted | Session creation failed; generic diagnostic did not execute | Entry and root cause unresolved; candidate exception is not a verified baseline |

[Lab 19](../labs/lab-19-vm-lifecycle/README.md) used a managed-identity token held in a shell variable; no account key, SAS or interactive Azure login inside the VM was used for Blob requests. A successful permitted read before and after the two denied requests supports the tested data-role boundary. The lab group was deleted after validation. No premium identity feature, administrator least-privilege or production compliance claim is made.

## Lab 20 — Local SSH and disk administration

| Identity or control | Observed result | Boundary |
|---|---|---|
| Existing Azure administrator | Deployed VM, disks and snapshot; restored disk moved between groups; final group absence reviewed | No minimum-role test, RBAC denial, role-assignment comparison or post-move authorization test |
| Local `azureuser` | SSH sign-in and sudo disk operations; read-only recovery and checksum comparisons | RSA user key and ED25519 server host key serve different purposes; client comparison and ACL correction were operator-observed, not in submitted ZIP; no Entra OS login |
| Subnet NSG | Saved priority-100 TCP 22 allow to `10.200.10.0/24`; subnet association captured | My IP source redacted; default rules retained; no external-source denial or complete effective-rule test |
| Snapshot/restored disk network policy | DenyAll in live overviews; restore and guest read succeeded | Export policy, not a filesystem ACL or a tested unauthorized-export denial |

[Lab 20](../labs/lab-20-disk-recovery-and-relocation/README.md) tested file integrity and resource-group relocation, not workload identity authorization. Both data partitions were unmounted for cleanup; local key path absence was captured. Both named groups were absent in a published directory-redacted portal list. Final costs and unrelated subscription state remain unverified.

## Lab 21 — Web entry and guest administration

| Boundary | Configuration and observation | Limit |
|---|---|---|
| Client HTTP | Subnet NSG priority 100 TCP 80 MyIP allow to 10.210.10.0/24; successful frontend requests | Source redacted; no outside-source denial test |
| Load-balancer probes | Priority 110 AzureLoadBalancer TCP 80 allow; priority 1000 deny other inbound; NSG subnet association captured | Full effective rules and detailed probe export absent |
| Guest administration | Azure Run Command used for service checks, stop/start and transient load; NIC form has no public IP/NSG | No narrow administrator-role permission boundary tested; Entra OS login and managed identity off |
| Application process | Cloud-init creates hostname page and systemd service; scale-out guest responded automatically | Demonstration HTTP service; no TLS or application identity authorization exercise |

The [Lab 21](../labs/lab-21-availability-and-scale/README.md) group was absent in the published author-redacted cleanup list; local private-key path False is published. Microsoft.Insights provider registration was retained; unrelated subscription resources were not audited.

## Lab 22 — Container registry image pulls

| Identity or control | Scope / configuration | Observation and boundary |
|---|---|---|
| id-mrtg-lab22-pull user-assigned identity | AcrPull on the lab registry, RBAC mode | Role list verified AcrPull / ServicePrincipal; registry-wide, not repository-specific; push and other-registry denial not tested |
| ACI and Container Apps registry settings | Same identity selected for image pull | ACI deployment command and app template use managed identity; application HTTP/HTTPS checks passed; no independent registry authentication audit log |
| Registry admin account | Disabled at registry creation | No registry password embedded in the deployment templates; identity revocation and anonymous-pull denial not tested |
| Application ingress | ACI public TCP 80; Container Apps public HTTPS to target port 80 | 8081 target produced 503, port 80 restored 200; routing test, not application identity authorization |

[Lab 22](../labs/lab-22-container-delivery/README.md) group absence is verified. The templates contain resource-ID expressions rather than credentials. Minimum administrator permissions, post-deletion role inventory and unrelated subscription state were not independently tested.

## Lab 23 — Application network boundary

| Caller / surface | Control | Observed result | Limit |
|---|---|---|---|
| Public HTTP client | HTTPS-only web app | HTTP 301 to HTTPS | Redirect observed; not authentication |
| Cloud Shell IPv4 HTTPS client | Lab23-Temporary-Deny, 0.0.0.0/0, priority 100 | 403 after rule propagation | Network denial, not identity authorization |
| Same test after removal | Rule removed with explicit action Deny; Allow all displayed | Validation response, HTTPS 200 | No least-privilege application role or managed-identity test |

[Lab 23 evidence](../labs/lab-23-managed-web-application/README.md) covers the application endpoint. SCM endpoint restrictions were not separately validated. Resource provisioning used the existing administrator session; no new scoped administration role was tested.

## Lab 24 — Slot configuration boundary

| Surface | Control / action | Observed result | Limit |
|---|---|---|---|
| Production and staging endpoints | HTTPS-only true on both | Application and static health requests 200 | No authentication or access-denial test |
| Environment configuration | LAB_ENVIRONMENT marked slot-specific on both slots | Initial Production/True and Staging/True; staging saved/live Staging verified after both swaps | Initial post-swap staging responses temporarily showed Production; not isolation between security principals |
| Release administration | Existing administrator session performed two swaps | Production code 1.0 → 2.0 → 1.0 | No new scoped role, separate operator identity or approval gate tested |

[Lab 24 results](../labs/lab-24-controlled-application-release/README.md). Slots shared one plan instance; sticky settings distinguish environment configuration and do not establish identity or compute isolation.

## Lab 25 — Log attribution and management lock

| Identity or control | Observation | Boundary |
|---|---|---|
| Existing administrator session | Workspace/export and controlled target operations completed | No minimum-permission or separate operator role test |
| CanNotDelete target lock | Delete failed with ScopeLocked/Conflict; retry succeeded after removal | Management lock, not RBAC denial; lock administrator permissions not narrowed |
| Raw Caller fingerprint | Same value across eight timeline events; differs from account/object comparisons | Field meaning and mismatch remain unresolved |
| Token object claim fingerprint | Failed request value c429cf354885 matched independent signed-in user object lookup | Supports directory-object attribution; not proof of a physical person |
| Selected published exports | Identity comparison uses 12-character SHA-256 prefixes; correlation IDs retained | Pseudonymization, not complete anonymization |

[Lab 25 evidence](../labs/lab-25-logs-and-operational-questions/README.md) records export removal and group absence. No sign-in-log analysis, new identity role or data-plane permission boundary was tested.

## Lab 26 — Detection versus notification control

| Surface | Control | Observed boundary |
|---|---|---|
| Target management operation | CanNotDelete lock | Three deletion attempts returned ScopeLocked; target remained present during tests |
| Alert detection | Failed Administrative group-delete rule scoped to target | Three distinct real fired instances; existing administrator used, no RBAC denial test |
| Notification delivery | Verified email receiver in Global action group | Sample Success/email plus baseline and recovery live emails |
| Processing rule | Target scope and exact alert-name filter; Suppress notifications | New alert remained Fired with Suppressed; later alert None with email after recovery |
| Administration | Alert rule accidentally disabled, then re-enabled | Enabled readback preserved; no separate operator or approval boundary |

[Lab 26 evidence](../labs/lab-26-actionable-alerts/README.md). Contact addresses and caller/subscription fields are redacted. Management locks and suppression do not establish identity authorization isolation. Final monitoring/target groups were absent; no per-child cleanup inventory was captured.

## Lab 27 — Network admission versus application health

| Surface | Control / operation | Observed boundary |
|---|---|---|
| Client 10.27.1.4 to app 10.27.2.4:80 | App NSG priority-200 inbound TCP Deny-Client-HTTP, source/destination /32 | Client timed out; IP flow named the deny rule; removing it restored default AllowVnetInBound and HTTP 200 |
| App localhost | Nginx service and local HTTP request during the fault | Active and HTTP 200; network denial did not stop the application |
| Guest administration | Existing Azure session used Run Command | Management invocation succeeded even when curl failed; no minimum-role or separate operator test |
| Application identity | Synthetic unauthenticated HTTP response | No managed identity, Entra OS login or application authorization boundary tested |

[Lab 27 evidence](../labs/lab-27-network-incident-response/README.md). Requested no new inbound SSH rule; full effective rules and external-source denial were not independently captured. Both lab VMs/group and the separate monitor were removed according to final named checks. Generated Cloud Shell key paths are shown without secret material; key-file removal was not verified.

## Lab 28 — Backup administration and recovered content

| Actor or boundary | Observed operation | Evidence limit |
|---|---|---|
| Existing lab administrator | Provider registration, VM/vault management, backup enable/restore/delete and cleanup | No new dedicated backup role assignment or least-privilege denial test captured |
| Azure Run Command | Guest disk preparation, controlled damage and restored-file hash verification | Interactive SSH access was not tested; generated key material was not published |
| Restored data volume | Explicit LUN 1 device mounted read-only with journal replay suppressed; three original hashes matched | File integrity test, not identity authorization or application recovery |
| Staging storage | HTTPS required, TLS 1.2 minimum, anonymous blobs disabled; public network/account-key access enabled | No private endpoint or managed-identity restore test; portal restore identity Disabled |
| Backup deletion boundary | DeleteBackupData completed; item SoftDeleted=true and ProtectionStopped; vault listed among deleted vaults | Retention enforced after deletion request; permanent purge unverified |

[Lab 28 evidence](../labs/lab-28-backup-with-a-proven-restore/README.md). The synthetic access.csv row is fixture content, not an implemented Azure role assignment. No premium identity feature, Resource Guard or multi-user authorization test was introduced.

## Lab 29 — Regional recovery administration and file integrity

| Actor or surface | Observed operation | Evidence limit |
|---|---|---|
| Existing lab administrator | Quota requests, source VM and ASR configuration, test failover, cleanup and group deletion | No separate recovery operator or minimum-role/denied-action test |
| Azure Run Command | Created original fixture and read/hashed recovered content | Test-VM invocation is operator-confirmed; output capture lacks resource header; interactive SSH not tested |
| Source network | No public IP; NIC NSG selected before deployment | No independent effective-rule/external-denial test or explicit-egress hardening claim |
| ASR automation and vault | ASR-managed updates, automation account created; vault identity deployment succeeded during setup | Exact generated role assignments and scopes not audited; no least-privilege claim |
| Recovered file | Same static content/timestamp and SHA-256 as original | Integrity evidence, not identity authorization, application recovery or measured data loss |

[Lab 29 evidence](../labs/lab-29-regional-recovery-exercise/README.md). The 28-image gallery uses two author-redacted resource inventories and a December 1 cost follow-up; raw subscription IDs and private-key material are excluded. No premium identity feature or new user-license trial was introduced. Test resources, source group and recovery group were removed; local private-key deletion was not verified.

## Lab 30 — Manual joiner, mover and leaver boundaries

| Actor / stage | Management access | Data / sign-in result |
|---|---|---|
| Preparation administrator | Existing inherited subscription Owner; temporary account-scoped Blob Data Contributor | Created both private fixtures using Entra authentication; minimum-admin-role isolation not tested |
| Alex, Finance member | Storage-account Reader inherited through Finance group | Finance fixture read allowed; HR data listing denied |
| Alex, moved to HR | Storage-account Reader inherited through HR group | HR fixture read allowed; Finance data listing denied |
| Alex, leaver | Disabled and zero memberships after manual removal; sessions revoked successfully | Fresh sign-in rejected; Azure Portal sign-in log 50057; existing access-token behavior not tested |
| Deleted lab identity | Alex retained in Deleted users | Active identity removed; permanent deletion not verified |

Each department’s Storage Blob Data Reader assignment was at its own container scope, while ordinary Reader was at account scope. No direct employee role assignment or account-wide department Blob data role was introduced. The visible inherited Unknown Contributor was not identified or removed; no complete subscription authorization audit is claimed. [Lab 30 results](../labs/lab-30-joiner-mover-leaver-across-services/README.md). No SAS, Shared Key, anonymous data access, premium workflow or Conditional Access policy was used for these tests.

## Lab 31 — Private network path plus scoped workload identity

| Actor / surface | Permission or control | Observed boundary / limit |
|---|---|---|
| Existing administrator | Existing Azure deployment/RBAC/Run Command access | Created resources and invoked guest-root scripts; minimum administrator privilege not tested |
| Worker managed identity | Storage Blob Data Contributor on operations only | Create/read and version-based restore succeeded without keys/SAS; write access intentional |
| Same worker to restricted | No scoped Blob data grant | ListBlobs returned OAuth 403 AuthorizationPermissionMismatch |
| Worker outbound Blob connection | Temporary exact source/destination /32 NSG deny, TCP 443 | Timeout with private DNS intact; IP flow identified rule; removing it restored GET/hash |
| Storage endpoint | Public networking/key/anonymous access disabled; HTTPS/TLS 1.2 | Successful worker requests used private DNS endpoint; independent authenticated public-client denial was not exercised |
| Storage logs | RequesterObjectId hashed to 12-character fingerprint | ed3e955b14b8 matched the live VM principal fingerprint; raw Object ID excluded |

[Lab 31 results](../labs/lab-31-mrtg-azure-operations-capstone/README.md). The source role, scoped access tests and logged attribution support the tested boundary; they do not establish protection from a compromised root worker, full effective-permission audit, premium identity governance or compliance. Active lab group/key cleanup was verified; directory-side identity deletion and permanent telemetry purge were not independently audited.

## Lab 32 — Scoped private-reader boundary

| Principal/phase | Role and scope | Observed behavior | Limit |
|---|---|---|---|
| Worker SystemAssigned identity, setup | Storage Blob Data Contributor on operations only | Synthetic PUT 201 and GET 200/content match | Same identity performed setup and steady-state work; no isolated uploader principal |
| Worker, baseline/recovery | Storage Blob Data Reader on operations only; Contributor removed | Original GET 200; new operations PUT and restricted list both 403 AuthorizationPermissionMismatch | Specific tested operations, not exhaustive effective-access proof |
| Worker, Reader removed | Reader count zero in management query | Early GET 200 at 21:51:59Z; later GET 403 at 22:30:38Z with private DNS unchanged | Not immediate token invalidation; exact deletion-event time and cache cause unproven |
| Worker, Reader restored | Reader on operations only | GET/content recovered at 22:33:05Z; write/restricted listing still denied | No broader data role was restored |
| Existing administrator | Cloud Shell management and elevated VM Run Command | Created containers/roles and ran VM probes | Least-privilege administrator isolation was not tested |

[Lab results](../labs/lab-32-rebuild-review-and-exam-readiness/README.md). Storage keys/anonymous/public networking stayed disabled. The group was deleted; downloaded private-key deletion was operator-confirmed. No raw principal IDs or bearer-token values are published.

## Planned continuation — Authorization tests

No new role assignments or effective-access results are claimed by adding the [continuation](continuation-roadmap.md). Lab 33 will compare direct, group and inherited Azure assignments; Lab 37 will isolate service-SAS policy revocation; Lab 39 will distinguish share authorization from folder ACLs; Lab 40 will separate DNS/network faults from data authorization. Record expected and actual allowed/denied operations under the specific tested identity before changing this matrix.
