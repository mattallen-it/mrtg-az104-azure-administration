# Lab 31 — Network fault and recovery drill

Prepared script; no live pass is claimed before the observed result. Run only against the disposable Lab 31 resources after identity checks pass. This adds a temporary outbound NSG deny rule for 10.31.1.4 -> 10.31.2.4 TCP 443, creates a fresh Blob request to observe a timeout, tries IP flow verify to name the blocking rule, removes the rule and reads the original blob/hash again. No data is overwritten. VM-agent public egress and metadata access are outside this exact destination tuple.

## Run

Upload lab31-network-fault-drill.zip to Cloud Shell, then:

```bash
cd "$HOME/mrtg-lab31"
unzip -n "$HOME/lab31-network-fault-drill.zip" -d network-drill
cd network-drill
sha256sum -c SHA256SUMS.txt
bash run-network-drill.sh
```

Run the script with `bash`; do not source it. The EXIT trap removes only the uniquely named temporary rule on normal completion or a handled script failure. It cannot guarantee removal if Cloud Shell is forcibly terminated or connectivity to Azure management is lost. If interrupted, check the rule and remove it with:

```bash
az network nsg rule delete \
  --resource-group rg-mrtg-lab31-capstone \
  --nsg-name nsg-mrtg-lab31-worker \
  --name Deny-Lab31-Blob-HTTPS
```

The script refuses a pre-existing rule/name/priority and verifies the observed worker and private-endpoint IPs before injecting the fault. Up to three fresh probes allow brief rule propagation. NSG changes apply to new connections, so every phase creates a new request. Token acquisition remains in memory; no access token or key is printed. Baseline hash/version metadata is only read.

## Evidence

Capture the fault rule and blocked probe as lab31-network-fault-timeout.png, the IP flow result as lab31-network-fault-ip-flow.png and the restored probe plus final pass/count as lab31-network-recovered.png. Save stdout and the generated evidence directory for the final evidence package; raw error files may contain identifiers and require publication review.

Expected: baseline HTTP 200 with original hash; blocked network timeout while DNS still resolves 10.31.2.4; IP flow Deny naming Deny-Lab31-Blob-HTTPS if available; restored HTTP 200 with the same hash; temporary rule count zero. NETWORK_FAULT_RECOVERY=PASS proves the observed request sequence and rule removal, not whole-application recovery or an RTO objective. IP flow diagnostics have a separate PASS/UNCONFIRMED/UNAVAILABLE result and must not be claimed successful unless observed.

Existing shared Network Watcher infrastructure may be used or enabled by the diagnostic API. No monitor or packet capture is requested. Record any platform resources created outside the lab group for cleanup review. Diagnostics are optional to successful rollback: an IP flow error does not leave the fault rule in place.

References:
- https://learn.microsoft.com/en-us/azure/virtual-network/network-security-groups-overview
- https://learn.microsoft.com/en-us/azure/network-watcher/diagnose-vm-network-traffic-filtering-problem-cli
