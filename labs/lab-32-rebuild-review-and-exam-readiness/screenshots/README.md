# Lab 32 — Evidence gallery

[Lab results](../README.md) · [Portfolio](../../../README.md) · [All labs](../../../docs/progress.md) · [Cost ledger](../../../docs/cost-ledger.md)

[Operations handover](../OPERATIONS-HANDOVER.md) · [Reviewed records](../artifacts/README.md) · [Checksums](../SHA256SUMS.txt)

**30 published screenshots.**

## Screenshot index

| Screenshot | Observation and scope |
|---|---|
| [lab32-authorization-fault.png](lab32-authorization-fault.png) | At 22:30:38Z, private DNS remained 10.32.2.4 and the operations GET returned 403 AuthorizationPermissionMismatch; fault confirmed. |
| [lab32-authorization-recovery.png](lab32-authorization-recovery.png) | At 22:33:05Z, operations GET 200/content match, operations write 403 and restricted list 403; recovery boundary passed. |
| [lab32-bootstrap-document.png](lab32-bootstrap-document.png) | Temporary setup identity obtained a token without logging it; document PUT 201, GET 200 and content/hash validation passed. |
| [lab32-bootstrap-role.png](lab32-bootstrap-role.png) | Temporary Storage Blob Data Contributor assignment was scoped only to operations; it was removed before the read-only baseline. |
| [lab32-bsv2-quota.png](lab32-bsv2-quota.png) | Corrected case-sensitive query shows Standard Bsv2 Family usage 0 of limit 4. |
| [lab32-cleanup-group-absent.png](lab32-cleanup-group-absent.png) | Evidence ZIP CRC check passed, group deletion completed and existence returned false at 22:44:42Z; archive refreshed. |
| [lab32-compute-preflight.png](lab32-compute-preflight.png) | Subscription Enabled, total regional vCPUs 0/14 and B2s_v2 restrictions empty. Family quota row was missing and is covered separately. |
| [lab32-containers-created.png](lab32-containers-created.png) | Management-plane container creation/list shows operations and restricted with anonymous PublicAccess None. |
| [lab32-final-configuration.png](lab32-final-configuration.png) | Final running private worker, exact Ubuntu image version, storage security and seven-day soft-delete properties; versioning readback null. |
| [lab32-final-resource-inventory.png](lab32-final-resource-inventory.png) | Thirteen ARM resources before cleanup and evidence archive creation. Child containers/assignments are not individually enumerated by this list. |
| [lab32-nat-review.png](lab32-nat-review.png) | Standard NAT gateway, four-minute idle timeout, new egress public IP and worker subnet only; review before creation. |
| [lab32-nat-subnet.png](lab32-nat-subnet.png) | Deployed NAT gateway associated with snet-worker 10.32.1.0/24 only. |
| [lab32-private-dns-vnet-link.png](lab32-private-dns-vnet-link.png) | Private DNS link to vnet-mrtg-lab32 Completed; auto-registration and fallback to internet disabled. |
| [lab32-private-endpoint-dns.png](lab32-private-endpoint-dns.png) | Deployed Blob endpoint/DNS integration map the storage hostname to 10.32.2.4. |
| [lab32-private-endpoint-review.png](lab32-private-endpoint-review.png) | Author-redacted creation review, blob target, private-endpoint subnet, dynamic IP and DNS integration. Supplied filename said created; this is a review screen, not an Approved-state capture. |
| [lab32-private-storage-connectivity.png](lab32-private-storage-connectivity.png) | At 21:34:14Z, worker DNS resolved 10.32.2.4 and certificate-validated TLS 1.3 connected to the same IP. |
| [lab32-read-only-boundary.png](lab32-read-only-boundary.png) | At 21:47:44Z, operations read 200/content match, write 403 and restricted list 403. |
| [lab32-reader-removal-propagation.png](lab32-reader-removal-propagation.png) | At 21:51:59Z, read still returned 200 after the removal count was zero; retain as delayed-enforcement evidence, not successful revocation. |
| [lab32-reader-restored-role.png](lab32-reader-restored-role.png) | At 22:31:59Z, Reader restored on operations only; Contributor absent in the returned direct/inherited role list. |
| [lab32-resource-group-created.png](lab32-resource-group-created.png) | Empty East US Lab 32 group with four expected tags; subscription ID masked. |
| [lab32-storage-created.png](lab32-storage-created.png) | Storage deployment complete for stmrtgl32handover01; this is the deployment overview. |
| [lab32-storage-review-basics.png](lab32-storage-review-basics.png) | Standard LRS Hot, public networking disabled, seven-day Blob/container soft delete, versioning disabled in creation review. |
| [lab32-storage-review-security.png](lab32-storage-review-security.png) | Secure transfer and portal Entra default enabled; anonymous/key access disabled, TLS 1.2 and Microsoft-managed encryption; no Defender for Storage. |
| [lab32-vnet-review.png](lab32-vnet-review.png) | VNet 10.32.0.0/16 with two private /24 subnets; Bastion, Firewall and DDoS Network Protection disabled. |
| [lab32-vnet-subnets.png](lab32-vnet-subnets.png) | Both deployed subnets have the expected ranges; worker NSG association was added afterward. |
| [lab32-worker-nsg-inbound.png](lab32-worker-nsg-inbound.png) | Custom Deny-All-Inbound rule, Any/Any, priority 4000; no inbound workload listener was tested. |
| [lab32-worker-nsg-subnet.png](lab32-worker-nsg-subnet.png) | Worker NSG attached to snet-worker in vnet-mrtg-lab32. |
| [lab32-worker-reader-role.png](lab32-worker-reader-role.png) | Storage Blob Data Reader on operations only after removing temporary Contributor. |
| [lab32-worker-vm-review-networking.png](lab32-worker-vm-review-networking.png) | Corrected VM review: public IP None, system-assigned identity On, no NIC NSG because worker subnet already has one. |
| [lab32-worker-vm-review.png](lab32-worker-vm-review.png) | Corrected Ubuntu B2s_v2/32-GiB Standard SSD review, Trusted Launch/Secure Boot/vTPM and contact-email redaction. Displayed compute USD 0.0832/hour; monthly estimate USD 63.14 is not session cost or the whole lab. |

## Capture notes

Setup ran December 25–26, 2026, America/Chicago; workload tests and cleanup ran December 26. Runtime output timestamps are UTC. All 30 PNGs preserve the supplied screenshot ZIP bytes; only the misleading private-endpoint review filename was corrected. The final VM review uses the supplied email-redacted replacement. No raw subscription/principal IDs or private-key contents are included. The private-endpoint Approved state and local key deletion were operator-reported, not separately screenshot-verified.

| File | What it establishes |
|---|---|
| [lab32-authorization-fault.png](lab32-authorization-fault.png) | At 22:30:38Z, private DNS remained 10.32.2.4 and the operations GET returned 403 AuthorizationPermissionMismatch; fault confirmed. |
| [lab32-authorization-recovery.png](lab32-authorization-recovery.png) | At 22:33:05Z, operations GET 200/content match, operations write 403 and restricted list 403; recovery boundary passed. |
| [lab32-bootstrap-document.png](lab32-bootstrap-document.png) | Temporary setup identity obtained a token without logging it; document PUT 201, GET 200 and content/hash validation passed. |
| [lab32-bootstrap-role.png](lab32-bootstrap-role.png) | Temporary Storage Blob Data Contributor assignment was scoped only to operations; it was removed before the read-only baseline. |
| [lab32-bsv2-quota.png](lab32-bsv2-quota.png) | Corrected case-sensitive query shows Standard Bsv2 Family usage 0 of limit 4. |
| [lab32-cleanup-group-absent.png](lab32-cleanup-group-absent.png) | Evidence ZIP CRC check passed, group deletion completed and existence returned false at 22:44:42Z; archive refreshed. |
| [lab32-compute-preflight.png](lab32-compute-preflight.png) | Subscription Enabled, total regional vCPUs 0/14 and B2s_v2 restrictions empty. Family quota row was missing and is covered separately. |
| [lab32-containers-created.png](lab32-containers-created.png) | Management-plane container creation/list shows operations and restricted with anonymous PublicAccess None. |
| [lab32-final-configuration.png](lab32-final-configuration.png) | Final running private worker, exact Ubuntu image version, storage security and seven-day soft-delete properties; versioning readback null. |
| [lab32-final-resource-inventory.png](lab32-final-resource-inventory.png) | Thirteen ARM resources before cleanup and evidence archive creation. Child containers/assignments are not individually enumerated by this list. |
| [lab32-nat-review.png](lab32-nat-review.png) | Standard NAT gateway, four-minute idle timeout, new egress public IP and worker subnet only; review before creation. |
| [lab32-nat-subnet.png](lab32-nat-subnet.png) | Deployed NAT gateway associated with snet-worker 10.32.1.0/24 only. |
| [lab32-private-dns-vnet-link.png](lab32-private-dns-vnet-link.png) | Private DNS link to vnet-mrtg-lab32 Completed; auto-registration and fallback to internet disabled. |
| [lab32-private-endpoint-dns.png](lab32-private-endpoint-dns.png) | Deployed Blob endpoint/DNS integration map the storage hostname to 10.32.2.4. |
| [lab32-private-endpoint-review.png](lab32-private-endpoint-review.png) | Author-redacted creation review, blob target, private-endpoint subnet, dynamic IP and DNS integration. Supplied filename said created; this is a review screen, not an Approved-state capture. |
| [lab32-private-storage-connectivity.png](lab32-private-storage-connectivity.png) | At 21:34:14Z, worker DNS resolved 10.32.2.4 and certificate-validated TLS 1.3 connected to the same IP. |
| [lab32-read-only-boundary.png](lab32-read-only-boundary.png) | At 21:47:44Z, operations read 200/content match, write 403 and restricted list 403. |
| [lab32-reader-removal-propagation.png](lab32-reader-removal-propagation.png) | At 21:51:59Z, read still returned 200 after the removal count was zero; retain as delayed-enforcement evidence, not successful revocation. |
| [lab32-reader-restored-role.png](lab32-reader-restored-role.png) | At 22:31:59Z, Reader restored on operations only; Contributor absent in the returned direct/inherited role list. |
| [lab32-resource-group-created.png](lab32-resource-group-created.png) | Empty East US Lab 32 group with four expected tags; subscription ID masked. |
| [lab32-storage-created.png](lab32-storage-created.png) | Storage deployment complete for stmrtgl32handover01; this is the deployment overview. |
| [lab32-storage-review-basics.png](lab32-storage-review-basics.png) | Standard LRS Hot, public networking disabled, seven-day Blob/container soft delete, versioning disabled in creation review. |
| [lab32-storage-review-security.png](lab32-storage-review-security.png) | Secure transfer and portal Entra default enabled; anonymous/key access disabled, TLS 1.2 and Microsoft-managed encryption; no Defender for Storage. |
| [lab32-vnet-review.png](lab32-vnet-review.png) | VNet 10.32.0.0/16 with two private /24 subnets; Bastion, Firewall and DDoS Network Protection disabled. |
| [lab32-vnet-subnets.png](lab32-vnet-subnets.png) | Both deployed subnets have the expected ranges; worker NSG association was added afterward. |
| [lab32-worker-nsg-inbound.png](lab32-worker-nsg-inbound.png) | Custom Deny-All-Inbound rule, Any/Any, priority 4000; no inbound workload listener was tested. |
| [lab32-worker-nsg-subnet.png](lab32-worker-nsg-subnet.png) | Worker NSG attached to snet-worker in vnet-mrtg-lab32. |
| [lab32-worker-reader-role.png](lab32-worker-reader-role.png) | Storage Blob Data Reader on operations only after removing temporary Contributor. |
| [lab32-worker-vm-review-networking.png](lab32-worker-vm-review-networking.png) | Corrected VM review: public IP None, system-assigned identity On, no NIC NSG because worker subnet already has one. |
| [lab32-worker-vm-review.png](lab32-worker-vm-review.png) | Corrected Ubuntu B2s_v2/32-GiB Standard SSD review, Trusted Launch/Secure Boot/vTPM and contact-email redaction. Displayed compute USD 0.0832/hour; monthly estimate USD 63.14 is not session cost or the whole lab. |

### lab32-authorization-fault

At 22:30:38Z, private DNS remained 10.32.2.4 and the operations GET returned 403 AuthorizationPermissionMismatch; fault confirmed.

![lab32-authorization-fault](lab32-authorization-fault.png)

### lab32-authorization-recovery

At 22:33:05Z, operations GET 200/content match, operations write 403 and restricted list 403; recovery boundary passed.

![lab32-authorization-recovery](lab32-authorization-recovery.png)

### lab32-bootstrap-document

Temporary setup identity obtained a token without logging it; document PUT 201, GET 200 and content/hash validation passed.

![lab32-bootstrap-document](lab32-bootstrap-document.png)

### lab32-bootstrap-role

Temporary Storage Blob Data Contributor assignment was scoped only to operations; it was removed before the read-only baseline.

![lab32-bootstrap-role](lab32-bootstrap-role.png)

### lab32-bsv2-quota

Corrected case-sensitive query shows Standard Bsv2 Family usage 0 of limit 4.

![lab32-bsv2-quota](lab32-bsv2-quota.png)

### lab32-cleanup-group-absent

Evidence ZIP CRC check passed, group deletion completed and existence returned false at 22:44:42Z; archive refreshed.

![lab32-cleanup-group-absent](lab32-cleanup-group-absent.png)

### lab32-compute-preflight

Subscription Enabled, total regional vCPUs 0/14 and B2s_v2 restrictions empty. Family quota row was missing and is covered separately.

![lab32-compute-preflight](lab32-compute-preflight.png)

### lab32-containers-created

Management-plane container creation/list shows operations and restricted with anonymous PublicAccess None.

![lab32-containers-created](lab32-containers-created.png)

### lab32-final-configuration

Final running private worker, exact Ubuntu image version, storage security and seven-day soft-delete properties; versioning readback null.

![lab32-final-configuration](lab32-final-configuration.png)

### lab32-final-resource-inventory

Thirteen ARM resources before cleanup and evidence archive creation. Child containers/assignments are not individually enumerated by this list.

![lab32-final-resource-inventory](lab32-final-resource-inventory.png)

### lab32-nat-review

Standard NAT gateway, four-minute idle timeout, new egress public IP and worker subnet only; review before creation.

![lab32-nat-review](lab32-nat-review.png)

### lab32-nat-subnet

Deployed NAT gateway associated with snet-worker 10.32.1.0/24 only.

![lab32-nat-subnet](lab32-nat-subnet.png)

### lab32-private-dns-vnet-link

Private DNS link to vnet-mrtg-lab32 Completed; auto-registration and fallback to internet disabled.

![lab32-private-dns-vnet-link](lab32-private-dns-vnet-link.png)

### lab32-private-endpoint-dns

Deployed Blob endpoint/DNS integration map the storage hostname to 10.32.2.4.

![lab32-private-endpoint-dns](lab32-private-endpoint-dns.png)

### lab32-private-endpoint-review

Author-redacted creation review, blob target, private-endpoint subnet, dynamic IP and DNS integration. Supplied filename said created; this is a review screen, not an Approved-state capture.

![lab32-private-endpoint-review](lab32-private-endpoint-review.png)

### lab32-private-storage-connectivity

At 21:34:14Z, worker DNS resolved 10.32.2.4 and certificate-validated TLS 1.3 connected to the same IP.

![lab32-private-storage-connectivity](lab32-private-storage-connectivity.png)

### lab32-read-only-boundary

At 21:47:44Z, operations read 200/content match, write 403 and restricted list 403.

![lab32-read-only-boundary](lab32-read-only-boundary.png)

### lab32-reader-removal-propagation

At 21:51:59Z, read still returned 200 after the removal count was zero; retain as delayed-enforcement evidence, not successful revocation.

![lab32-reader-removal-propagation](lab32-reader-removal-propagation.png)

### lab32-reader-restored-role

At 22:31:59Z, Reader restored on operations only; Contributor absent in the returned direct/inherited role list.

![lab32-reader-restored-role](lab32-reader-restored-role.png)

### lab32-resource-group-created

Empty East US Lab 32 group with four expected tags; subscription ID masked.

![lab32-resource-group-created](lab32-resource-group-created.png)

### lab32-storage-created

Storage deployment complete for stmrtgl32handover01; this is the deployment overview.

![lab32-storage-created](lab32-storage-created.png)

### lab32-storage-review-basics

Standard LRS Hot, public networking disabled, seven-day Blob/container soft delete, versioning disabled in creation review.

![lab32-storage-review-basics](lab32-storage-review-basics.png)

### lab32-storage-review-security

Secure transfer and portal Entra default enabled; anonymous/key access disabled, TLS 1.2 and Microsoft-managed encryption; no Defender for Storage.

![lab32-storage-review-security](lab32-storage-review-security.png)

### lab32-vnet-review

VNet 10.32.0.0/16 with two private /24 subnets; Bastion, Firewall and DDoS Network Protection disabled.

![lab32-vnet-review](lab32-vnet-review.png)

### lab32-vnet-subnets

Both deployed subnets have the expected ranges; worker NSG association was added afterward.

![lab32-vnet-subnets](lab32-vnet-subnets.png)

### lab32-worker-nsg-inbound

Custom Deny-All-Inbound rule, Any/Any, priority 4000; no inbound workload listener was tested.

![lab32-worker-nsg-inbound](lab32-worker-nsg-inbound.png)

### lab32-worker-nsg-subnet

Worker NSG attached to snet-worker in vnet-mrtg-lab32.

![lab32-worker-nsg-subnet](lab32-worker-nsg-subnet.png)

### lab32-worker-reader-role

Storage Blob Data Reader on operations only after removing temporary Contributor.

![lab32-worker-reader-role](lab32-worker-reader-role.png)

### lab32-worker-vm-review-networking

Corrected VM review: public IP None, system-assigned identity On, no NIC NSG because worker subnet already has one.

![lab32-worker-vm-review-networking](lab32-worker-vm-review-networking.png)

### lab32-worker-vm-review

Corrected Ubuntu B2s_v2/32-GiB Standard SSD review, Trusted Launch/Secure Boot/vTPM and contact-email redaction. Displayed compute USD 0.0832/hour; monthly estimate USD 63.14 is not session cost or the whole lab.

![lab32-worker-vm-review](lab32-worker-vm-review.png)
