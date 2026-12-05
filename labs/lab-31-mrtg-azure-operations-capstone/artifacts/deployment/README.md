# Lab 31 deployment preparation

This is a prepared template, not evidence of a completed deployment. Run only `bash prepare.sh` for this step. It builds the template, verifies the existing resource group/provider registrations, generates a local SSH key if absent, pins an Ubuntu image version, validates the ARM template and produces a what-if summary. It does not create workload resources or register providers.

## Planned workload

| Component | Intended configuration |
|---|---|
| Worker | One Standard_B2s_v2 Ubuntu 22.04 Gen2 VM; pinned image version; 32-GiB Standard SSD OS disk; no VM public IP; no inbound access rule |
| Identity | System-assigned identity; Storage Blob Data Contributor on operations container only; no data role on restricted |
| Worker task | Read/write synthetic operations documents; controlled overwrite and restore from Blob version; Contributor is intentional for this processing/recovery task |
| Storage | Standard LRS Hot; public network access disabled from creation; anonymous and Shared Key access disabled; HTTPS/TLS 1.2 |
| Network | 10.31.0.0/16; worker 10.31.1.0/24; private endpoint 10.31.2.0/24; Blob private DNS zone and VNet link |
| Outbound | Standard NAT gateway and its Standard public IP; explicit egress for VM-agent/Run Command functions, no inbound NAT |
| Recovery | Blob versioning and seven-day Blob/container soft delete; this is document recovery, not whole-VM or regional recovery |
| Telemetry | Blob StorageRead/StorageWrite/StorageDelete to Log Analytics; 30-day workspace retention and 0.1-GB daily ingestion cap |
| Access path | Existing administrator invokes Run Command; no SSH entry, Bastion or premium identity license required |

The worker is authorized to write its own operations data. This is not a read-only managed-identity scenario. The separate restricted container supplies the data-permission denial test. The NSG denies inbound; default outbound rules remain, so this is not an egress-filtering or production-hardening claim. NAT enables outbound access and is not an application firewall.

## Costs and runtime

Paid meters include VM runtime, OS disk, NAT gateway, NAT public IP, Blob private endpoint, storage capacity/operations/versions and possible Log Analytics ingestion. No exact session cost is claimed. Review those components using your subscription pricing before deployment. The daily ingestion cap can overshoot and is not a spending limit. A deallocated VM still leaves chargeable disk, NAT, private endpoint and other retained resources. Delete the whole disposable group when the guided tests finish. No Recovery Services vault or Azure Firewall is in this design.

## Run the current step

1. Upload the ZIP to Azure Cloud Shell in Bash mode.
2. Extract into a dedicated directory, preserving any existing local files:

```bash
mkdir -p "$HOME/mrtg-lab31"
unzip -n "$HOME/lab31-deployment-preparation.zip" -d "$HOME/mrtg-lab31"
cd "$HOME/mrtg-lab31"
sha256sum -c SHA256SUMS.txt
bash prepare.sh
```

If the uploaded ZIP is elsewhere, replace only its path in the unzip command. If the manifest check fails, stop. On a new package revision use a new extraction directory instead of mixing versions. A missing provider stops preparation and prints the namespace; share that result before proceeding. Role assignment validation needs the current administrator to have role-assignment permissions at the lab scope.

Capture `evidence/what-if-summary.txt` as `lab31-bicep-what-if.png` and the pinned image version as `lab31-ubuntu-image-version.png`. The raw what-if JSON can contain subscription IDs and principal IDs; keep it private until redacted for publication. Do not upload the `private/` directory or display key contents. `parameters.local.json` has a public key, not the private key, but it stays local.

**Stop after the what-if summary.** We will review the changes before running deployment. Compilation and what-if do not guarantee region capacity or successful runtime access. No Azure deployment, data-access test, log ingestion or recovery test has been executed from this package yet.

## Planned guided validation after deployment

- Verify resource inventory, no VM public IP, private DNS resolution and managed-identity access through the Blob private endpoint.
- Verify operations access succeeds and restricted-container access is denied without keys or SAS.
- Review a tag-only Bicep change and redeploy from preserved source.
- Introduce a scoped outbound denial to the private endpoint, observe workload failure, diagnose it and remove the rule; this preserves management egress.
- Overwrite a synthetic proof blob, recover its original version and compare SHA-256.
- Query StorageBlobLogs for observed successful/failed operations and cleanup all disposable resources.

Runtime commands will be supplied after the deployment review; they are not embedded in this preparation package.

## References

- https://learn.microsoft.com/en-us/azure/virtual-network/ip-services/default-outbound-access
- https://learn.microsoft.com/en-us/azure/nat-gateway/nat-gateway-design
- https://learn.microsoft.com/en-us/azure/storage/common/storage-private-endpoints
- https://learn.microsoft.com/en-us/azure/storage/blobs/monitor-blob-storage
- https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/deploy-what-if
