# Lab 32 operations handover

[Results](README.md) · [Evidence](screenshots/README.md) · [Execution records](artifacts/README.md)

Status: historical disposable workload; resource group removed December 26, 2026. This document consolidates the operator's short answers and guided corrections. It is not a verbatim unaided response or an independently tested deployment script.

## Workload and owner

MRTG Cloud Operations owned a private Ubuntu document reader in East US. Final identity permission was Storage Blob Data Reader on the operations container only. The test document was operations/handover-proof.txt. Reading it succeeded; creating a new operations blob and listing restricted were denied. Listing restricted is the observed negative test, not an exhaustive test of every possible operation in that container.

## Rebuild requirements

Use a fresh disposable group with the documented four tags. Recreate the 10.32.0.0/16 VNet, private worker 10.32.1.0/24 and endpoint 10.32.2.0/24 subnets, worker NSG and explicit outbound NAT. Configure Standard LRS Hot storage with public networking, Shared Key and anonymous access disabled, HTTPS/TLS 1.2 required and seven-day Blob/container soft delete. Create operations and restricted using the management API. Use a blob private endpoint and the linked privatelink.blob.core.windows.net zone.

Recheck current quota, SKU restrictions, prices and image availability before deploying. The executed VM was Standard_B2s_v2 with a 32-GiB Standard SSD, no public IP and SystemAssigned identity. The portal used latest; the final recorded Ubuntu exactVersion was 22.04.202612220. Generate a new private SSH key locally; the original was deleted. Source templates and local credentials were not exported. Rebuilding from this checklist has not itself been retested after cleanup.

## Setup and steady-state access

During setup, the VM identity temporarily held Storage Blob Data Contributor on operations and uploaded synthetic content through the private path. Remove that setup grant and use Reader before the operational baseline. Do not present setup and read-only steady state as separately isolated identities. The administrator's Run Command capability executes elevated guest code and was not isolated by a minimum-role exercise.

## Verification sequence

1. Confirm deployed public/key/anonymous restrictions and VM identity/address configuration.
2. From the worker, resolve the normal storage hostname to the actual private-endpoint IP and complete certificate-validated TLS. The executed endpoint was 10.32.2.4; worker was 10.32.1.4. A rebuild's actual addresses must be checked.
3. Verify original document GET 200 and expected bytes/SHA-256. Verify a unique new-blob write and restricted-container listing both return 403 AuthorizationPermissionMismatch.
4. For a controlled authorization exercise, remove only the lab Reader assignment after preparing an exact-scope rollback. Capture the management result and new UTC-stamped requests; do not infer immediate denial.
5. Restore Reader only and retest original GET/content plus both negative operations. Do not solve a read-only requirement by restoring broad Contributor.

## Diagnose before changing

| Observation | Next check |
|---|---|
| Wrong/public DNS address | Private zone record, VNet link and resolver path |
| Private DNS but TCP/TLS timeout or failure | Routing, NSGs, endpoint state and certificate/hostname; retain management access |
| HTTP 401 | Token audience/validity and authentication context; never print the bearer token |
| HTTP 403 AuthorizationPermissionMismatch | Required data action, exact container scope, direct/inherited assignments and propagation |
| Read succeeds after role removal | Retain it as an observation; recheck assignments and later requests before claiming enforcement or a precise cause |

In the executed exercise, read was still allowed at 21:51:59Z and was denied at 22:30:38Z; no exact revocation delay was established. Reader restoration at 22:31:59Z was followed by successful bounded recovery at 22:33:05Z. These are sparse observation times, not a service SLA.

## Cleanup and cost ownership

Preserve runtime records and hashes before deleting the disposable group; verify group absence afterward. Remove the downloaded temporary private key separately. Scope any shared-resource cleanup explicitly; no fresh shared-resource audit was performed here. Record posted resource-group cost when available, keeping the date/filter and any attribution limits. Budget notifications and VM deallocation do not stop every lab meter. Do not treat the USD 63.14 VM/disk monthly estimate as actual lab cost.
