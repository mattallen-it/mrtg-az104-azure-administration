# Lab 32 — Guided workload rebuild and operations handover

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Validated](https://img.shields.io/badge/Status-Validated-2E7D32)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Evidence gallery](screenshots/README.md) · [Cost ledger](../../docs/cost-ledger.md)

**Published evidence:** 30 screenshots · [Checksums](SHA256SUMS.txt) · [Execution artifacts](artifacts/README.md) · [Operations handover](OPERATIONS-HANDOVER.md).

## Outcome

**Rebuilt a private Azure worker with guidance, proved container-scoped read-only access, observed delayed enforcement after role removal, and recovered the original access boundary.** Operations document read returned 200, operations write and restricted-container listing returned 403. After Reader removal, a later read returned 403 while DNS remained private; restoring Reader recovered read 200 with matching content and continued write/restricted-list denials.

Setup ran December 25–26, 2026, America/Chicago. The disposable group returned exists=false on December 26 at 22:44:42Z (16:44:42 Central). The operator confirmed deleting the downloaded temporary SSH private key. Posted cost remains unverified. This replaces the planned independent-rebuild scope with the actual guided execution; no independent troubleshooting assessment or exam-readiness score is claimed.

## Business problem

MRTG needs a small private document reader that another administrator can rebuild, diagnose and clean up from clear operating records. Network admission, token acquisition and data authorization must be checked separately. Removing a role in the management plane must not be reported as immediate loss of data access without a new request demonstrating denial.

## Environment and decisions

| Component | Executed configuration |
|---|---|
| Resource group | rg-mrtg-lab32-handover, East US |
| Tags | Environment=Lab; Project=MRTG-AZ104-Administration; Lab=Lab-32; Owner=MRTG-Cloud-Operations |
| Preflight | Subscription Enabled; regional vCPUs 0/14; Bsv2 family 0/4; Standard_B2s_v2 restrictions empty |
| Worker | vm-mrtg-lab32-worker; Standard_B2s_v2; Ubuntu Server 22.04 LTS x64 Gen2; 32-GiB Standard SSD LRS |
| Image provenance | Portal selected latest; final image reference recorded Canonical ubuntu-22_04-lts/server, exactVersion 22.04.202612220; no predeployment version pin claimed |
| VM security | Creation review: Trusted Launch, Secure Boot/vTPM enabled; SSH public-key account mrtgadmin; public inbound ports None |
| Identity | System-assigned; temporary setup Contributor on operations, replaced by Storage Blob Data Reader on operations only |
| Network | vnet-mrtg-lab32 10.32.0.0/16; snet-worker 10.32.1.0/24; private worker IP 10.32.1.4; no VM public IP |
| Inbound baseline | nsg-mrtg-lab32-worker attached to worker subnet; Deny-All-Inbound priority 4000; no additional NIC NSG |
| Outbound | Standard nat-mrtg-lab32 and pip-mrtg-lab32-egress attached to worker subnet only; four-minute TCP idle timeout |
| Storage | stmrtgl32handover01; Standard LRS Hot; operations and restricted containers, anonymous PublicAccess None |
| Storage security | Public networking disabled; Shared Key false; anonymous false; HTTPS true; minimum TLS1_2; portal defaults to Entra authorization |
| Private access | pe-mrtg-lab32-blob at 10.32.2.4 in snet-private-endpoints 10.32.2.0/24; blob subresource |
| DNS | privatelink.blob.core.windows.net in lab group; VNet link Completed, auto-registration/fallback disabled; runtime DNS and certificate-validated TLS 1.3 passed |
| Data protection | Seven-day Blob/container soft delete configured; versioning disabled in review and null in final readback; no restore test in this lab |
| Administration/telemetry | Administrator used Cloud Shell and elevated VM Run Command; boot diagnostics enabled; no Log Analytics workspace, diagnostic-log ingestion, alerts or Bastion deployed |

The worker's final task is read-only. Its own identity temporarily wrote the setup document through the private endpoint; this was not a separately isolated administrator upload identity. Contributor was removed before establishing the Reader baseline. NAT provides explicit outbound connectivity, not comprehensive egress filtering. Private endpoint network policies were disabled on its subnet; no NSG was attached there. Management permissions were not reduced to a least-privilege administrator role.

## Work performed

1. Created the tagged disposable group, private /24 subnets and worker NSG with guided portal settings.
2. Created the private-only LRS account, corrected Shared Key/portal-Entra settings and configured seven-day soft delete. Created the Blob endpoint with DNS integration; the operator reported Approved. Deployed endpoint/DNS records and the VNet link were captured.
3. Checked subscription, regional/family quota and SKU restrictions. A case-sensitive family filter initially omitted its row; the corrected query showed 0/4.
4. Created Standard NAT/public IP for worker-subnet egress. Corrected a proposed VM public IP and identity Off before deployment. Deployed the Ubuntu worker with no public IP and a system-assigned identity.
5. Ran a read-only DNS/TLS probe from the VM: storage resolved to 10.32.2.4 and completed a certificate-validated TLS 1.3 connection. Created both containers through container-rm management APIs while public access stayed disabled.
6. Temporarily assigned operations-scoped Storage Blob Data Contributor. Fixed a pasted Python bytes-literal syntax error; the corrected script acquired a managed-identity storage token without logging it, created handover-proof.txt with If-None-Match *, read it back and checked bytes/SHA-256.
7. Added operations-scoped Reader and removed Contributor. Verified original read 200/content match, new probe write 403 AuthorizationPermissionMismatch and restricted list 403 AuthorizationPermissionMismatch.
8. Removed Reader for one controlled fault. The first shell attempt failed because scope variables were empty; the self-contained block recomputed and checked them, then returned a Reader count of zero. Redundant old commands outside the subshell still failed; they did not undo removal. A read remained allowed at 21:51:59Z; a later read at 22:30:38Z returned authorization 403 while DNS was still 10.32.2.4.
9. Restored Reader only. At 22:33:05Z, original read/content recovered and both negative tests remained denied. Saved final configuration/inventory, verified the evidence ZIP, deleted the group and recorded false at 22:44:42Z. The operator confirmed local temporary-key deletion.
10. Reviewed short operator handover answers and clarified container scope, private DNS/path, delayed enforcement and evidence of 200 to 403 to 200. Published handover wording is a guided consolidation, not a verbatim independent assessment.

## Validation results

| Test | Observed result | Evidence |
|---|---|---|
| Deployed subnet/NSG/NAT configuration | Expected /24s, worker NSG association and NAT on worker only | [Subnets](screenshots/lab32-vnet-subnets.png), [NSG](screenshots/lab32-worker-nsg-subnet.png), [NAT](screenshots/lab32-nat-subnet.png) |
| VM private address/identity | Running, 10.32.1.4, public IP empty, SystemAssigned | [Final configuration](screenshots/lab32-final-configuration.png) |
| Private DNS and TLS | At 21:34:14Z, DNS/remote IP 10.32.2.4, TLSv1.3, both checks PASS | [Connectivity](screenshots/lab32-private-storage-connectivity.png) |
| Storage admission readback | PublicNetwork Disabled, SharedKey false, Anonymous false, HTTPS true, TLS1_2 | [Final configuration](screenshots/lab32-final-configuration.png), [security record](artifacts/evidence/storage-security-final.json) |
| Setup document | PUT 201, GET 200, content/hash match | [Bootstrap](screenshots/lab32-bootstrap-document.png) |
| Read-only baseline | At 21:47:44Z, GET 200/content match; operations write and restricted list both 403 AuthorizationPermissionMismatch | [Boundary](screenshots/lab32-read-only-boundary.png) |
| Role removal management view | Reader count zero after self-contained command; old standalone commands afterward show empty-scope errors | Conversation capture; not a clean end-to-end shell run or exact deletion-event timestamp |
| Early post-removal request | At 21:51:59Z, read still 200; neither negative test became allowed | [Delayed enforcement](screenshots/lab32-reader-removal-propagation.png) |
| Authorization fault | At 22:30:38Z, private DNS unchanged, GET 403 AuthorizationPermissionMismatch | [Fault](screenshots/lab32-authorization-fault.png) |
| Restored assignment | At 22:31:59Z, Reader on operations only; Contributor absent from returned direct/inherited list | [Restored role](screenshots/lab32-reader-restored-role.png) |
| Recovery | At 22:33:05Z, GET 200 and original content/hash; operations write and restricted list still 403 | [Recovery](screenshots/lab32-authorization-recovery.png) |
| Evidence integrity | Supplied ZIP CRC and seven manifest hashes passed; nested ZIP matches updated standalone upload | [Original archive](artifacts/lab32-final-evidence.zip), [original manifest](artifacts/SHA256SUMS.txt) |
| Cleanup | Group exists=false at 22:44:42Z; local private-key deletion operator-confirmed | [Cleanup](screenshots/lab32-cleanup-group-absent.png) |

Original/read/recovered synthetic document SHA-256:

```text
da5d1c94cc173290b9cb5f3dcf8592f0ae9d9f4a15f59d73561e06037156d7e4
```

The payload was MRTG Lab 32 operations document followed by Synthetic lab data only., with a newline after each line. Recovery here means restoring authorization, not recovering overwritten/deleted data. The document bytes did not change.

## Troubleshooting and lessons

- Case matters in JMESPath substring filters: the first quota query omitted Bsv2; a corrected filter produced the family row.
- Creation reviews caught an unwanted VM public IP and disabled identity before deployment. Storage Shared Key was also disabled before creation.
- A pasted bytes literal became an unterminated string. Replacing it with a complete triple-quoted bytes literal fixed syntax; the failed Python script did not perform the upload.
- Cloud Shell variables were missing after the original role block. A self-contained subshell recomputed scope/identity and rejected empty values. Variables created inside parentheses do not persist afterward; repeating old commands outside that block still failed.
- Management-plane count zero did not demonstrate immediate data denial. The early successful read and later 403 are both retained. The sparse samples and absence of an exact deletion-event timestamp do not establish exact revocation latency or prove whether a service/token cache caused the delay. Requesting a token does not prove it was newly issued.
- AuthorizationPermissionMismatch with private DNS and a service HTTP response supported an authorization diagnosis. No DNS/network change was needed to recover the read; restoring the exact Reader assignment recovered the expected boundary.
- Operator answers needed clarification, particularly the precise denied operations and the distinction between changing roles and observing access behavior. This was a guided learning review.

## Cleanup and costs

The pre-cleanup ARM inventory recorded 13 entries: VNet, NSG, storage account, Blob endpoint/NIC, private DNS zone/link, NAT gateway/public IP, SSH public-key resource, worker NIC, VM and managed OS disk. It is not an exhaustive list of child containers, roles or extension state. The operator preserved the seven-record archive and manifest; the uploaded copy was verified and is now published unchanged with its extracted records. Group deletion completed; the existence check returned false at 2026-12-26T22:44:42Z, and the archive was refreshed with cleanup records.

The operator confirmed deleting the downloaded lab32-worker-admin private-key file after group cleanup. This is a confirmation, not a captured filesystem absence test or secure-erasure claim. Shared resources outside the group, directory-wide assignments, retained/deleted service data and subscription budgets were not freshly audited; no zero-residual-charge claim is made.

The corrected VM review displayed compute at USD 0.0832/hour and a VM/disk monthly estimate of USD 63.14. These are estimates, not a complete Lab 32 session total; NAT/public IP, private endpoint/DNS, storage/operations and actual runtime are separate meters. No premium Entra/Microsoft 365 user-license purchase or trial was used. Posted usage, credit application, cash cost, cumulative cash and final billing remain unverified. See the [cost ledger](../../docs/cost-ledger.md) for the pending dated follow-up.

## Evidence and limits

The [gallery](screenshots/README.md) publishes **30 reviewed screenshots**. The [reviewed execution records](artifacts/README.md) include the unchanged final ZIP, its seven extracted records and original manifest. All seven hashes passed verification. [SHA256SUMS.txt](SHA256SUMS.txt) covers the 30 published screenshots and all public artifact bytes. The private-endpoint review uses the author's subscription-ID redaction, and the VM review uses the author's email-redacted replacement. No raw subscription/principal IDs, private-key contents or token values are published. The supplied endpoint image named created was renamed review because it precedes creation; Approved is operator-reported.

![Authorization recovered while the write/restricted boundaries remain denied](screenshots/lab32-authorization-recovery.png)

The [operations handover](OPERATIONS-HANDOVER.md) consolidates the guided review, rebuild requirements, diagnostic checks and cleanup responsibilities. This validates the executed guided scope, not an independently authored IaC rebuild, blind fault investigation, least-privilege administrator separation, storage-log attribution, retention restore, compliance certification or AZ-104 exam readiness. No live Log Analytics/alert validation, production workload or exact propagation-time guarantee is claimed. The separate continuation plan for Labs 33–52 is outside this publication; this completes the original 32-lab portfolio.

[← Lab 31](../lab-31-mrtg-azure-operations-capstone/README.md) · [All labs](../../docs/progress.md) · [Lab 33 →](../lab-33-why-does-this-identity-have-access/README.md)
