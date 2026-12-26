# MRTG architecture

**Status: Labs 01–32 validated for their documented executed scopes. Disposable Azure workload groups were removed after testing. Lab 16 additionally demonstrated local AD DS Kerberos authentication and department file access over a P2S VPN/file private endpoint; no Entra identity synchronization or production hybrid DNS is claimed.**

The initial Lab 01 baseline used the existing Entra directory and active `MRTG-AZ104-Lab-Subscription` with Owner access. A $10 monthly budget was configured. The temporary tagged resource group was deleted; no paid workload was deployed. Later workload deployments and cleanup are recorded below. This is historical evidence, not a live inventory check. See [Lab 01](../labs/lab-01-subscription-inventory-and-cost-baseline/README.md).

## Observed Azure organization

[Lab 02](../labs/lab-02-resource-organization-and-management-hierarchy/README.md) recorded the subscription directly under **Tenant Root Group**. Two empty departmental groups in Central US were created and tagged, then deleted. The final resource-group list was empty. No management groups were created and the subscription was not moved.

[Lab 04](../labs/lab-04-scoped-administration/README.md) recreated separate temporary Operations and Security resource groups. Assigned security groups received Reader and Contributor on Operations only. A Reader tag write was rejected, while the Operator saved a tag change; that Operator received 401 on Security and could not add a role assignment on Operations. Cleanup captures show no matching Lab 04 groups or resource groups and only the original administrator in active users; permanent deletion was not checked.

## Demonstrated workload networking

[Lab 09](../labs/lab-09-traffic-permissions/README.md) tested ASG-based HTTP access and a denied alternate port. Removing and restoring client ASG membership changed observed access; its resource group was deleted.

[Lab 10](../labs/lab-10-peering-and-route-investigation/README.md) connected Operations (`10.100.0.0/16`) and Security (`10.101.0.0/16`) by VNet peering. Ubuntu VMs at `10.100.10.4` and `10.101.10.4` passed ICMP and TCP/22 tests initiated from both sides. An Operations-subnet user route for `10.101.10.0/24` with next hop None caused packet loss and TCP failure. Removing the route restored the tested connectivity. Both VMs had no public IP; temporary default outbound access was explicitly enabled on their subnets. The Lab 10 group was removed, and its October 18 posted cost review showed USD 0.13.

[Lab 11](../labs/lab-11-name-resolution-and-application-availability/README.md) linked `mrtg.internal` to `vnet-mrtg-lab11-app` (`10.110.0.0/16`). The client at `10.110.20.4` resolved `app.mrtg.internal` to the internal Standard load balancer at `10.110.10.10`, serving nginx on web01 (`10.110.10.4`) and web02 (`10.110.10.5`). Stopping web02 nginx left successful requests through web01; restarting it returned both backends to observed traffic. An incorrect DNS A record caused named access to time out while direct frontend-IP access worked; restoring the record restored named access. Private subnets used explicit NAT egress and NIC NSGs. The group was deleted; October 21 posted cost was USD 0.15.

[Lab 12](../labs/lab-12-private-access-and-administrator-entry/README.md) used `vnet-mrtg-lab12-private` (`10.120.0.0/16`), a client VM at `10.120.10.4`, and a Blob private endpoint at `10.120.20.4`. Bastion Developer provided SSH entry without a VM public IP. A container-scoped managed identity read the test blob with HTTP 200 through a Storage service endpoint, then through the private endpoint with public network access disabled. Private DNS resolved the normal storage hostname to the endpoint IP; the home portal received 403. The 11-resource group was deleted; the October 24–31 cost snapshot showed USD 1.74.

These results establish the tested network behavior. Those Labs 09–12 results do not establish application authentication, production hardening, or a retained running environment. Lab 16 hybrid connectivity and SMB authentication are documented separately below.

## Demonstrated workstation storage transfers

[Lab 13](../labs/lab-13-storage-baseline-and-transfer/README.md) deployed one Standard LRS Hot storage account in Central US. A private container held three synthetic files uploaded using Microsoft Entra user authentication with a storage-account-scoped Storage Blob Data Contributor role. Public network access was enabled for the workstation transfers; anonymous blob access and account-key access were disabled. Two initial file comparisons passed and the CSV mismatched; downloading the CSV again produced a matching hash. All three final SHA-256 comparisons passed. The storage account resource group was deleted and absent from the filtered list. A November 3 cost capture showed Storage and Bandwidth at USD 0.00 with an unavailable Actual cost total.

## Demonstrated blob recovery

[Lab 15](../labs/lab-15-recover-an-accidental-document-deletion/README.md) used a disposable Standard LRS Hot storage account in Central US, a private container, and Entra-authenticated portal operations through a public endpoint. Blob and container soft delete were configured for 7 days. Soft-delete recovery was tested before enabling versioning; an overwrite was subsequently recovered from an earlier version. Both fresh recovery downloads matched the original SHA-256. An exported lifecycle rule targets block blobs under `lab15-recovery/` for Cool tier after more than 30 days since modification; execution was not observed. The lab group was absent from the November 5 cleanup list, and November 6 reported cost remained below USD 0.01.

## Existing foundation

The earlier IAM repository documents Hyper-V, `mrtg.local`, `MRTG-DC01`, `MRTG-DC02`, `MRTG-LOG01` (Splunk), and `MRTG-CLIENT-01`. Lab 16 verified CLIENT01 domain sign-ins and trust against MRTG-DC01 and MRTG-DC02. The other systems and present runtime state are not revalidated.

## Proposed Azure workload

This diagram remains a target design, not a live deployment inventory. Lab 12 separately demonstrated the managed-identity and protected-storage relationship described above. Dashed arrows denote proposed relationships. The diagram omits the separate, historical Lab 16 VPN/file-share path shown below. On-premises identity synchronization remains unimplemented.

```mermaid
flowchart TD
    U["Future test users and groups"] -.-> R["Future scoped Azure RBAC"]
    R -.-> C["Disposable compute workload"]
    R -.-> S["Protected storage"]
    N["Network controls and private access"] -.-> C
    N -.-> S
    C -.-> M["Managed identity"]
    M -.-> S
    C -.-> O["Monitoring and alerts"]
    S -.-> O
    C -.-> B["Backup and restore tests"]
    S -.-> B
```

Network reachability and identity authorization must both be tested; success at one does not establish the other. RBAC management access does not automatically establish data access.

## State register

| Component | Status | Evidence | Next verification |
|---|---|---|---|
| On-premises domain and systems | Documented in previous IAM series | [Prior repository](https://github.com/mattallen-it/MRTG-Enterprise-IAM-Lab-Series) | Confirm health only when needed |
| Azure directory, subscription, and budget | Baseline validated; retained at cleanup | [Lab 01](../labs/lab-01-subscription-inventory-and-cost-baseline/README.md) | Recheck context and costs at next session |
| Temporary Lab 01 resource group | Created, tagged, then deleted | Lab 01 creation and cleanup evidence | Recreate only when needed |
| Lab 02 departmental groups | Operations and Security groups created, then deleted | [Lab 02](../labs/lab-02-resource-organization-and-management-hierarchy/README.md) | Historical evidence; no groups retained |
| Management hierarchy | Tenant Root Group → lab subscription inspected | Lab 02 hierarchy capture | Recheck before hierarchy changes |
| Lab 03 cloud identities and groups | Two synthetic users and four groups created, then cleaned up | [Lab 03](../labs/lab-03-employee-and-contractor-lifecycle/README.md); active-list cleanup captured, permanent user deletion confirmed by operator | Historical evidence; no lab objects retained |
| Lab 04 scoped management roles | Reader and Contributor tested at temporary Operations resource-group scope; active-object cleanup captured, role removal operator-confirmed | [Lab 04](../labs/lab-04-scoped-administration/README.md) | Recreate scoped assignments if needed for a workload |
| Lab 06 recovery identity | Created, reset, password changed, recovery sign-in captured, and removed from active users | [Lab 06](../labs/lab-06-password-recovery-and-licensing/README.md); reset and target audit evidence; permanent deletion not verified | Historical evidence; recreate only if needed |
| Lab 07 manual review environment | Contributor corrected to Reader; reviewer read/write boundary tested; temporary assignment, resource group, group, and active user cleaned up | [Lab 07](../labs/lab-07-access-review-and-cost-review/README.md) | Historical evidence; no Lab 07 workload retained |
| Lab 08 address plan | VNet and two private subnets deployed; portal overlap validation captured; lab resource group deleted | [Lab 08](../labs/lab-08-address-plan-and-subnets/README.md) | Historical evidence; no Lab 08 VNet retained |
| NetworkWatcherRG | Present in the final unfiltered resource-group list; contents not inspected | Lab 08 cleanup capture | Inspect before using Network Watcher features |
| Lab 09 traffic controls | ASG HTTP tests, access removal/restoration, and cleanup validated | [Lab 09](../labs/lab-09-traffic-permissions/README.md) | Historical evidence; no Lab 09 workload retained |
| Lab 10 peering and routes | Two-VM connectivity, user-route failure, and recovery validated; group removed | [Lab 10](../labs/lab-10-peering-and-route-investigation/README.md); sanitized cleanup evidence published | Historical evidence; no Lab 10 workload retained |
| Lab 11 DNS and application availability | Private DNS, internal load balancing, backend failure/recovery and DNS fault isolation/recovery validated; group deleted | [Lab 11](../labs/lab-11-name-resolution-and-application-availability/README.md) | Historical evidence; no Lab 11 workload retained |
| Private access and storage boundary | Service/private endpoint reads, private DNS and public denial validated; lab group deleted | [Lab 12](../labs/lab-12-private-access-and-administrator-entry/README.md) | Historical evidence; further storage lifecycle tests in Labs 14–17 |
| Managed identity for workloads | Container-scoped Storage Blob Data Reader assigned to client VM; authenticated HTTP 200 read verified | [Lab 12](../labs/lab-12-private-access-and-administrator-entry/README.md) | Write denial and cross-container access not tested |
| Lab 13 storage transfers | Three files uploaded/downloaded with Entra authentication; final SHA-256 hashes matched; group removed | [Lab 13](../labs/lab-13-storage-baseline-and-transfer/README.md) | Historical evidence; mismatch cause and final cost total unverified |
| Lab 15 blob recovery | Soft-delete and version recovery verified by SHA-256; lifecycle configured; group removed | [Lab 15](../labs/lab-15-recover-an-accidental-document-deletion/README.md) | Historical evidence; lifecycle execution not observed |
| Lab 18 reproducible configuration | NSG, VNet/subnet and empty storage deployed and rebuilt from unchanged Bicep/parameters; same outputs and no-change plan; final group deleted | [Lab 18](../labs/lab-18-reproducible-mrtg-deployment/README.md) | Historical evidence; no traffic/data test or post-rebuild individual security readback; final cost unverified |
| Lab 19 VM lifecycle and scoped data access | VM/disk resize and return passed persistence checks; container Reader GET 200, PUT/cross-container GET 403; group removed | [Lab 19](../labs/lab-19-vm-lifecycle/README.md) | Historical evidence; Bastion session failure unresolved; November 15 posted usage USD 0.05, final billing unverified |
| Administrative log investigation | Export, KQL timeline/failure attribution and deletion recovery | [Lab 25](../labs/lab-25-logs-and-operational-questions/README.md) | Historical evidence; groups/export removed |
| Alert notification control | Real email, suppression and restored delivery | [Lab 26](../labs/lab-26-actionable-alerts/README.md) | Historical evidence; monitoring and target groups absent |
| Network incident response | Validated; disposable group and connection monitor removed | [Lab 27](../labs/lab-27-network-incident-response/README.md) | Historical one-path incident evidence; USD 0.69 posted group usage November 26; separate monitor excluded |
| Backup-service disk restore | Validated; active lab groups and targeted restore point collection removed; vault soft-deleted | [Lab 28](../labs/lab-28-backup-with-a-proven-restore/README.md) | Three recovered hashes match; scheduled purge December 11 remains unverified |
| Regional recovery | Planned | None | Lab 29 |
| Lab 16 AD DS and Azure Files | Snapshot recovery; rebuilt P2S/private endpoint, Kerberos and Finance/HR folder tests passed; Azure group, hosts override and storage AD object removed | [Lab 16](../labs/lab-16-department-file-access-and-the-ad-bridge/README.md) | Historical evidence; final rebuild cost unverified; local test users/groups/OU retained |
| Hybrid connectivity and identity | Lab 16 private VPN SMB path and local AD DS Kerberos demonstrated; no Entra synchronization | Lab 16 user connectivity and CIFS ticket evidence | Hybrid DNS forwarding, identity sync and narrower share assignments remain future work |

Removed deployments remain documented as historical evidence. The proposed workload diagram does not represent running resources.


## Lab 16 — Historical AD DS file-access bridge

CLIENT01 (`192.168.10.20`) retained local DC connectivity while its Azure VPN interface received `172.30.240.2` from pool `172.30.240.0/24`. OpenVPN SSL terminated at `vpngw-mrtg-lab16` in VNet `10.160.0.0/16`. The `file` private endpoint was `10.160.1.4` in subnet `10.160.1.0/24`; GatewaySubnet was `10.160.255.0/26`. Storage public network access was disabled.

```mermaid
flowchart TD
    C["CLIENT01: Finance or HR session"] -->|"P2S certificate VPN"| P["Azure file private endpoint: 10.160.1.4"]
    C -->|"Kerberos ticket request"| D["Local AD DS: mrtg.local"]
    P --> S["Azure Files: departments"]
    D -.->|"Storage account registration"| S
    S --> A["Finance and HR folder ACLs"]
```

The Azure private DNS zone was integrated with the endpoint, but CLIENT01 resolved the normal storage hostname through a temporary hosts entry. This is not proof of DNS forwarding over VPN. The default SMB Share Contributor permission covered authenticated users; group-based Windows ACLs implemented folder separation. Azure resources, the client override and the storage-account AD computer object were removed after testing; the diagram is historical, not a retained deployment.

## Lab 18 — Historical Bicep baseline and rebuild

[Lab 18](../labs/lab-18-reproducible-mrtg-deployment/README.md) created `rg-mrtg-lab18-iac` in Central US. Bicep declared `nsg-mrtg-lab18-app`, `vnet-mrtg-lab18` (`10.180.0.0/16`) with inline `snet-app` (`10.180.10.0/24`) associated with that NSG, and an empty Standard LRS Hot storage account. The custom inbound deny used priority 1000. Storage readback showed HTTPS required, TLS 1.2 minimum, disabled public network, Shared Key and anonymous blob access. No VM or private endpoint was created; no traffic or storage data access was tested.

A parameter override changed all three Environment tags to Test. Priority 99 was rejected at provider preflight; priority 1000 remained, and baseline restoration succeeded. Deleting/recreating the same group and deploying unchanged source produced identical saved outputs and passing source hashes; final what-if reported three no-change resources. This proves the tested reconstruction, not workload data recovery or every-property equality. The final group was deleted and `az group exists` returned false. The proposed workload diagram above remains a separate target design.

## Lab 19 — Historical VM lifecycle and workload identity

[Lab 19](../labs/lab-19-vm-lifecycle/README.md) deployed `vm-mrtg-lab19-01` in Central US, in `vnet-mrtg-lab19` (`10.190.0.0/16`) and `snet-vm` (`10.190.10.0/24`). The subnet had default outbound access false, a Microsoft.Storage service endpoint and a subnet NSG. The initial Canonical Ubuntu VM had only private IP `10.190.10.4`; Bastion Developer provisioned but session requests failed. A temporary public IP enabled the SSH fallback. Its My IP rule is captured as a pre-save form with the source omitted; final effective source restriction and external-source denial were not independently captured.

The original B2ts_v2 VM was deallocated, changed to B2s_v2, started, then returned to B2ts_v2 through another deallocate/resize/start cycle. The 4 GiB managed data disk mounted by filesystem UUID, and its fixture hash passed after both changes. The final Linux device name differed from its initial name, reinforcing the UUID choice. This is lifecycle persistence evidence, not backup recovery.

Storage account `stmrtgl19aec191bf` held two private containers. The VM's system-assigned identity received Storage Blob Data Reader only on `lab19-readable`. Storage public network access stayed Enabled with default Deny, bypass None and one allowed subnet through the service endpoint; no private endpoint or private DNS path was deployed. IMDS-token REST tests returned readable GET 200, readable PUT 403 and restricted-container GET 403; a final readable GET returned 200. The temporary administrator account-scoped setup data role was removed before these tests. SSH used the local OS user, independently of the workload's Entra identity.

The ten-resource group, including Bastion, temporary public IP, VM, both disks and storage, was deleted; group existence returned false. The downloaded private-key path was also removed. This describes removed historical resources and does not change the proposed workload diagram above into a live inventory.

## Lab 20 — Historical data-disk recovery and group relocation

[Lab 20](../labs/lab-20-disk-recovery-and-relocation/README.md) deployed an Ubuntu B2ts_v2 VM at `10.200.10.4` in private subnet `10.200.10.0/24` of `vnet-mrtg-lab20` (`10.200.0.0/16`). A subnet NSG allowed TCP 22 through a saved My IP rule whose source is redacted; a temporary public IP provided SSH entry. No Bastion, managed identity or Entra OS login was used.

The 4 GiB Standard SSD LRS data disk at LUN 0 was unmounted before an incremental Standard_ZRS snapshot. Snapshot state was Available, completion 100, Succeeded and DenyAll. Deleting one fixture and overwriting another caused the expected missing-file and mismatch results while a CSV remained unchanged. A new Standard SSD LRS disk restored from the snapshot at LUN 1 passed all three original hashes on a read-only, no-journal-replay mount. Both copies retained the same filesystem UUID and were identified by LUN mapping.

The restored disk was detached and moved from `rg-mrtg-lab20-source` to `rg-mrtg-lab20-recovery`, remaining in Central US. Reattachment to the original VM and the repeated three passing hashes verified the tested post-move data. This was a resource-group move, not a regional migration. Both data partitions were unmounted for cleanup; a published directory-redacted portal list had no matching lab groups, and downloaded-key removal returned False. These are removed historical resources; final billing is unverified.

November 15 cost reviews recorded USD 0.05 for the Lab 19 group and USD 0.03 for both Lab 20 groups combined. These dated posted totals do not establish final billed or out-of-pocket charges. Lab 18 was unavailable in the November group-name filter; no attributable cost was established. See the [cost ledger](cost-ledger.md).

## Lab 21 — Historical zonal web scale set

[Lab 21](../labs/lab-21-availability-and-scale/README.md) used Flexible VMSS `vmss-mrtg-lab21-web` in `rg-mrtg-lab21-scale`, Central US. Initial Standard_B2ts_v2 Ubuntu instances were independently observed in zones 1 and 2. Private subnet `snet-web` (`10.210.10.0/24`) belonged to `vnet-mrtg-lab21` (`10.210.0.0/16`). NIC creation disabled per-instance public IPs and NIC NSGs; the subnet NSG allowed client HTTP and AzureLoadBalancer probes before denying other inbound traffic.

Public Standard `lb-mrtg-lab21-web` used frontend `fe-web`, backend pool `be-web`, TCP 80 rule `rule-http`, `probe-http` and explicit outbound SNAT rule `out-web` (1024 ports per instance). Cloud-init supplied a Python hostname web page managed by systemd. Run Command provided administration without public SSH. Stopping one web service left sampled requests through the other backend; restoring it returned both hostnames. This was a service-failure test, not an availability-zone outage.

Manual scaling and bounded CPU autoscale each completed 2 → 3 → 2. Autoscale min/default 2, max 3 respected the 6-vCPU Bsv2 family quota. Rules used >70% average CPU for 5 minutes to add 1 and <30% for 10 minutes to remove 1, with 5-minute cooldowns. Missing Microsoft.Insights registration initially prevented saving; registration resolved it. Successful scale-up/down events and final two-backend HTTP samples are published. Final zone placement was not re-inspected. Group absence was verified in the published author-redacted cleanup image, the local key path returned False, and November 16 posted usage was USD 0.34; final billing and unrelated resource state remain unverified.

## Lab 22 — Historical container delivery

[Lab 22](../labs/lab-22-container-delivery/README.md) used a Basic registry in rg-mrtg-lab22-containers, Central US, with its admin account disabled. Microsoft's sample image was imported as mrtg-web:v1. User-assigned id-mrtg-lab22-pull had AcrPull at registry scope. ACI used that identity for image pull, public HTTP port 80 and 1 vCPU / 1.5 GiB; Running with zero restarts and HTTP 200 was captured, then tags were applied and the group was stopped.

A Consumption-profile Container Apps environment had no configured persistent log destination. The app used the same image/identity, external HTTPS ingress to port 80, Single revision mode, 0.25 vCPU / 0.5 GiB and configured 0–1 replica bounds. HTTPS 200, wrong-target-port 8081/503 and restored-port-80/200 were observed. Replica scaling, private networking, application authentication and authorization denials were not tested. Stable API 2024-03-01 ARM templates resolved the failed extension request; uploaded artifacts match captured SHA-256 hashes but require external prerequisites. Final group absence was verified; unrelated and platform-managed groups were not separately audited. Posted usage increased from USD 0.28 on November 19 to USD 0.32 on November 20; both dated captures are retained, neither establishes final billing.

## Lab 23 — Historical managed web application

[Lab 23](../labs/lab-23-managed-web-application/README.md) deployed a Python 3.12 Flask web app to asp-mrtg-lab23-free, a Linux F1 plan in East US 2, after quota support resolution. The group metadata location remained Central US. The default public hostname used HTTPS-only, minimum TLS 1.2 and Always On false. Remote ZIP build installed dependencies. LAB_ENVIRONMENT changed Development → Validation without source redeployment; application and static health requests returned 200. HTTP redirected 301 to HTTPS. A temporary IPv4 deny-all rule returned 403; explicit Deny removal restored Allow all and 200. This was public endpoint filtering, with no application authentication, private endpoint or managed identity. Original source/ZIP hashes match the capture. The group was deleted; November 21 cost-filter search had no match and attributable costs remain unconfirmed.

## Lab 24 — Historical release and rollback

[Lab 24](../labs/lab-24-controlled-application-release/README.md) used one East US 2 Linux S1 Standard instance in rg-mrtg-lab24-release. Python 3.12 app app-mrtg-lab24-f3a07c66 had production and staging HTTPS-only endpoints sharing the plan. Separate original source ZIPs embedded versions 1.0 and 2.0; remote build was enabled on both. LAB_ENVIRONMENT was configured as Production or Staging with slotSetting=true. Promotion and a deliberate second swap changed production 1.0 → 2.0 → 1.0. Initial staging samples temporarily showed Production after each swap; later saved-setting and live-response checks verified Staging with the expected version. Application/health samples returned 200; continuous availability was not measured. There was no database, identity integration or private networking. Original hashes match, group existence=false verifies cleanup, and the November 21 cost-filter search had no match.

## Lab 25 — Historical administrative log investigation

[Lab 25](../labs/lab-25-logs-and-operational-questions/README.md) exported subscription-wide Administrative Activity Logs through diag-mrtg-lab25-activity to law-mrtg-lab25 in rg-mrtg-lab25-logs, East US 2, PerGB2018 with 30-day configured retention. KQL filtered the separate empty rg-mrtg-lab25-target. Two group writes, lock creation and a blocked delete produced eight timeline records. ScopeLocked/Conflict explained the failure; the token object claim fingerprint matched the signed-in user object while raw Caller did not directly match the account or object fingerprint. Lock removal preceded successful deletion. The final export list was empty and both groups absent. No VM, sign-in logs, Sentinel or alert notification was deployed. Original queries/results and configuration hashes are retained; attributable cost is unconfirmed.

## Lab 26 — Historical alert notification control

[Lab 26](../labs/lab-26-actionable-alerts/README.md) placed Global action group ag-mrtg-lab26-email, Activity Log alert alert-lab26-target-delete-failed and processing rule apr-lab26-suppress-delete-email in rg-mrtg-lab26-alerts. The separate empty rg-mrtg-lab26-target carried a CanNotDelete lock. An Administrative Failed resource-group delete triggered email. A target-scoped processing rule with exact alert-name filter suppressed actions while a new alert still fired; after disabling suppression and restoring the accidentally disabled alert rule, another alert showed None and email arrived. No VM, workspace or automated remediation was deployed. Final group checks both false; cleanup returned already-absent errors. The existing USD 10 subscription budget and thresholds were rechecked; attributable cost was not captured.

## Cost evidence reconciliation — November 22–23, 2026

The [cost ledger](cost-ledger.md) retains dated follow-ups without adding repeated snapshots together. Lab 16 remained USD 5.88, Lab 19 USD 0.05, Lab 20 USD 0.03 across both groups, Lab 21 USD 0.34, Lab 22 USD 0.32 and Lab 24 USD 0.06. Labs 15 and 17 each showed below USD 0.01. Labs 13, 14 and 23 displayed USD 0.00 service breakdowns with Actual --. Labs 18 and 25 remained unavailable in November 23 group-filter searches; Lab 26 showed Azure Monitor USD 0.00 with Actual -- and no target-group match. These are historical reported/displayed values, not final invoices or evidence of current resource state. Lab 26 separately revalidated the retained USD 10 monthly subscription budget and thresholds.

## Lab 27 — Historical private network incident response

[Lab 27](../labs/lab-27-network-incident-response/README.md) used two Central US B2s_v2 Ubuntu VMs in vnet-mrtg-lab27 (10.27.0.0/16): client 10.27.1.4 in snet-client (10.27.1.0/24) and Nginx app 10.27.2.4 in snet-app (10.27.2.0/24). Run Command provided administration; deployment requested Standard public IPs for egress and no added SSH rule. A full effective-rule inventory was not captured. Separate NIC NSGs were requested; the app NSG was directly exercised.

Connection Monitor cm-mrtg-lab27-client-app in NetworkWatcherRG used law-mrtg-lab27 and a TCP 80 test every 30 seconds. A priority-200 inbound Deny-Client-HTTP rule targeting the client /32 and app /32:80 changed client HTTP 200 to timeout/000. IP flow verify named that rule while localhost HTTP remained 200. Removing the rule restored AllowVnetInBound and client 200; monitor snapshots changed green/0% failed to red/53.5% over a mixed hour and back to green/0% in a short recovery window. No identity authorization or availability SLA was tested.

The named connection monitor was deleted separately; final monitor count=0 and lab group exists=false. The shared Network Watcher was retained; key-file cleanup, permanent workspace purge, unrelated state and final cost were not verified.

Lab 27 cost follow-up on November 26 showed USD 0.69 posted for rg-mrtg-lab27-network: VMs 0.62, Virtual Network 0.04, Storage 0.03, Bandwidth below 0.01 and Log Analytics 0.00. The NetworkWatcherRG monitor is outside this filter. Final total cost, invoice and cash spend remain unverified; see the [cost ledger](cost-ledger.md).

## Lab 28 — Historical Azure Backup recovery

[Lab 28](../labs/lab-28-backup-with-a-proven-restore/README.md) used a Central US Ubuntu Standard_B2s_v2 VM, a 4 GiB data disk and rsv-mrtg-lab28 in rg-mrtg-lab28-backup. VNet 10.28.0.0/16 and subnet 10.28.1.0/24 contained source 10.28.1.4; Run Command provided administration. LRS vault storage, DefaultPolicy daily backup/30-day retention, two-day instant snapshots and AlwaysON 14-day soft deletion were observed.

After deletion and overwrite of synthetic files, an earlier filesystem-consistent point restored OS/data disks into rg-mrtg-lab28-restore using Standard LRS staging storage. The selected point displayed Snapshot and Vault-Standard; vault-only recovery was not isolated. The restored data disk was attached at LUN 1, mounted read-only without journal replay and verified against three original SHA-256 hashes held on the source OS disk. No restored-OS boot, application or regional failover was tested.

Both lab groups and the named restore point collection in shared AzureBackupRG_centralus_1 were removed. The vault remains listed as soft-deleted, with purge scheduled December 11, 2026 at 11:44:52 AM Central; permanent purge is unverified. Shared platform groups remain. November 28 posted usage was USD 1.49 across the two disposable groups; shared-group snapshots are excluded, so final total remains unverified.

## Lab 29 — Historical regional recovery test

[Lab 29](../labs/lab-29-regional-recovery-exercise/README.md) replicated an East US Ubuntu 22.04 Standard_B2s_v2 VM with Standard SSD OS disk and no public IP to West US 2. Source vnet-eastus-1 / snet-eastus-1 held 172.16.0.4; target vnet-eastus-1-asr was verified in West US 2 despite its name. Cache storage was in East US, while the Recovery Services vault and automation account were in West US 2. Normal churn, Standard SSD replica and 24-hour-retention-policy were configured.

Microsoft's downloadable kernel module resolved error 151141 for kernel 6.8.0-1073-azure / Mobility Service 9.68.7978.1 according to the operator report and subsequent healthy protection. ASR test failover succeeded in 2m 29s; the recovered static proof file matched its original SHA-256. No committed failover, application RTO, actual outage or failback was tested. RPO snapshots were 2 minutes before the test and 4 seconds later, not guaranteed data-loss bounds.

Test cleanup succeeded in 1m 11s; the test VM disappeared, replication was removed and all three lab groups were absent. Shared NetworkWatcherRG and AzureBackupRG_centralus_1 remain. Approved quotas remain subscription settings. The December 1 review shows USD 0.78 posted November usage across all three lab groups; final billing and cash spend remain unverified. Separate vault retention state and local private-key removal were not verified.

## Lab 30 — Historical lifecycle across management and data access

[Lab 30](../labs/lab-30-joiner-mover-leaver-across-services/README.md) used one East US Standard LRS Hot StorageV2 account in rg-mrtg-lab30-jml. Public networking was enabled without private endpoints; HTTPS/TLS 1.2 was required and anonymous/Shared Key authorization disabled. Two private containers, finance and hr-data, held small synthetic proof files.

| Entitlement | Scope | Membership-driven result |
|---|---|---|
| Reader for both department groups | Storage account | Portal navigation without Blob data entitlement |
| Finance group: Storage Blob Data Reader | finance container | Finance read allowed while Alex belonged to Finance |
| HR group: Storage Blob Data Reader | hr-data container | HR read allowed after moving Alex to HR |
| Preparation administrator: Storage Blob Data Contributor | Storage account | Prepared both fixtures; separate from Alex tests |

Opposite-department data listing was denied at both employee stages. Profile Department changed separately from manual group membership. Offboarding removed membership, disabled the account and invoked session revocation; fresh sign-in failed with 50057. Existing-token Blob access was not replayed. The Azure group and lab groups were removed; Alex remained soft-deleted. Shared subscription roles, including an unresolved inherited Unknown Contributor, were not altered. No new user license or premium lifecycle automation was used. December 5 posted Lab 30 group usage was below USD 0.01; final billing remains unverified.

## Lab 31 — Historical private worker operations capstone

[Lab 31](../labs/lab-31-mrtg-azure-operations-capstone/README.md) deployed an East US Ubuntu B2s_v2 worker from preserved Bicep. Worker 10.31.1.4 had no public IP; Blob DNS resolved to endpoint 10.31.2.4 through the linked private zone. Storage public networking, Shared Key and anonymous access were disabled. A Standard NAT gateway/public IP supplied explicit outbound connectivity for management-agent operations; no inbound application endpoint was deployed.

| Boundary | Control and observed result |
|---|---|
| Worker to operations data | System-assigned identity with container-scoped Blob Data Contributor; write 201 and read 200 |
| Worker to restricted container | No Blob data grant; OAuth list returned 403 AuthorizationPermissionMismatch |
| Network admission | Scoped priority-200 outbound NSG deny caused timeout; IP flow named rule; removal restored read/hash |
| Data protection | Original service-side Blob version fetched after controlled overwrite, then uploaded as new current version; original SHA-256 restored |
| Telemetry | Blob diagnostic categories to Log Analytics; successful/denied OAuth operations and seven-step recovery sequence observed; requester fingerprint matched live VM |

A revision parameter update succeeded incrementally after reviewing provider-default/reference noise; this was not a zero-drift what-if result. The group was deleted and temporary SSH-key absence verified. East US, Central US and West US 2 Network Watchers remain in the shared group. Permanent workspace-data purge remains unverified. The December 13 group-filtered cost review shows USD 0.18 posted December usage; final billing and cash spend remain unverified. No whole-VM/regional recovery, production egress-hardening or minimum-admin-role claim is made.

## Lab 32 — Guided private-reader rebuild and authorization recovery

[Lab 32](../labs/lab-32-rebuild-review-and-exam-readiness/README.md) rebuilt a disposable East US Ubuntu B2s_v2 reader with guidance. The worker at 10.32.1.4 had no public IP. A worker-subnet NSG denied inbound traffic; Standard NAT/public IP provided explicit outbound connectivity. Storage was Standard LRS Hot with public networking, Shared Key and anonymous access disabled. The Blob endpoint at 10.32.2.4 and linked private DNS zone supported a runtime certificate-validated TLS 1.3 check.

The worker's system-assigned identity temporarily wrote its setup document under operations-scoped Data Contributor, then ran under operations-scoped Data Reader. Operations GET/content succeeded; a new write and restricted list returned 403. Removing Reader initially left a successful read, then a later request returned AuthorizationPermissionMismatch with private DNS unchanged. Restoring Reader recovered GET/content and preserved both negative tests. This is authorization recovery, not data restoration or an exact revocation-latency measurement.

The pre-cleanup inventory recorded 13 ARM entries. Group absence was verified at 2026-12-26T22:44:42Z; local key deletion was operator-confirmed. Shared-resource state, final charges and budget were not freshly audited. No Log Analytics workspace, storage-log diagnostics, alert rule, production endpoint, independently authored IaC rebuild or exam-readiness assessment was validated. See the [operations handover](../labs/lab-32-rebuild-review-and-exam-readiness/OPERATIONS-HANDOVER.md), [reviewed records](../labs/lab-32-rebuild-review-and-exam-readiness/artifacts/README.md) and [cost ledger](cost-ledger.md).

## Planned continuation — Labs 33–52

The [continuation roadmap](continuation-roadmap.md) defines future disposable exercises, not an extension of the live Azure estate. Planned work revisits identity/governance, storage, compute, networking and telemetry/recovery before an independent incident exercise. Rebuild only the minimum dependencies needed for a session. Actual topology, configuration and cleanup will be recorded after execution; the historical results above remain unchanged.
