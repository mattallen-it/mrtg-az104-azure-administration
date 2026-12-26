# Lab 23 — Evidence gallery

[Lab results](../README.md) · [Portfolio](../../../README.md) · [All labs](../../../docs/progress.md) · [Cost ledger](../../../docs/cost-ledger.md)

**16 published screenshots.**

## Screenshot index

| Screenshot | Observation and scope |
|---|---|
| [lab23-web-provider-registered.png](lab23-web-provider-registered.png) | Microsoft.Web registration completed. |
| [lab23-plan-regions-and-runtimes.png](lab23-plan-regions-and-runtimes.png) | F1 Linux region and Python runtime discovery; support does not establish subscription quota. |
| [lab23-free-plan-quota-blocked.png](lab23-free-plan-quota-blocked.png) | Central US group created; F1 deployment rejected with a zero limit. |
| [lab23-eastus2-free-plan-quota-blocked.png](lab23-eastus2-free-plan-quota-blocked.png) | East US 2 F1 deployment also rejected before support resolution. |
| [lab23-linux-free-plan-created.png](lab23-linux-free-plan-created.png) | Post-resolution plan creation: East US 2, F1 Free, Linux true. |
| [lab23-python-webapp-created-https-only.png](lab23-python-webapp-created-https-only.png) | Python web app Running with HTTPS-only true. |
| [lab23-python-zip-deployment-succeeded.png](lab23-python-zip-deployment-succeeded.png) | Source creation and remote ZIP deployment; build/runtime success; subscription ID redacted by author. |
| [lab23-development-https-health-200.png](lab23-development-https-health-200.png) | Initial Development application and static health route both return 200. |
| [lab23-app-setting-validation-https-200.png](lab23-app-setting-validation-https-200.png) | Saved setting and live response both Validation; HTTPS 200. |
| [lab23-http-redirects-to-https-301.png](lab23-http-redirects-to-https-301.png) | HTTP 301 with HTTPS Location header. |
| [lab23-access-restriction-denied-403.png](lab23-access-restriction-denied-403.png) | Saved IPv4 deny rule and observed 403. |
| [lab23-access-restriction-removed-recovery-200.png](lab23-access-restriction-removed-recovery-200.png) | Explicit Deny removal; Allow all restored and application 200. |
| [lab23-final-runtime-and-source-hashes.png](lab23-final-runtime-and-source-hashes.png) | Python 3.12, TLS minimum 1.2, Always On false, source/ZIP hashes. |
| [lab23-resource-group-deleted.png](lab23-resource-group-deleted.png) | Deletion followed by az group exists=false. |
| [lab23-cost-filter-no-match.png](lab23-cost-filter-no-match.png) | November 21 cost-filter search returns No items found; billing name redacted; broader totals are not Lab 23 cost. |
| [lab23-cost-review-2026-11-22.png](lab23-cost-review-2026-11-22.png) | November 22 Lab 23 cost review |

## Capture notes

November 20–21, 2026 local execution. Setup, observed requests and cleanup are distinguished below.

### web provider registered

Microsoft.Web registration completed.

![Microsoft.Web registration completed.](lab23-web-provider-registered.png)

### plan regions and runtimes

F1 Linux region and Python runtime discovery; support does not establish subscription quota.

![F1 Linux region and Python runtime discovery; support does not establish subscription quota.](lab23-plan-regions-and-runtimes.png)

### free plan quota blocked

Central US group created; F1 deployment rejected with a zero limit.

![Central US group created; F1 deployment rejected with a zero limit.](lab23-free-plan-quota-blocked.png)

### eastus2 free plan quota blocked

East US 2 F1 deployment also rejected before support resolution.

![East US 2 F1 deployment also rejected before support resolution.](lab23-eastus2-free-plan-quota-blocked.png)

### linux free plan created

Post-resolution plan creation: East US 2, F1 Free, Linux true.

![Post-resolution plan creation: East US 2, F1 Free, Linux true.](lab23-linux-free-plan-created.png)

### python webapp created https only

Python web app Running with HTTPS-only true.

![Python web app Running with HTTPS-only true.](lab23-python-webapp-created-https-only.png)

### python zip deployment succeeded

Source creation and remote ZIP deployment; build/runtime success; subscription ID redacted by author.

![Source creation and remote ZIP deployment; build/runtime success; subscription ID redacted by author.](lab23-python-zip-deployment-succeeded.png)

### development https health 200

Initial Development application and static health route both return 200.

![Initial Development application and static health route both return 200.](lab23-development-https-health-200.png)

### app setting validation https 200

Saved setting and live response both Validation; HTTPS 200.

![Saved setting and live response both Validation; HTTPS 200.](lab23-app-setting-validation-https-200.png)

### http redirects to https 301

HTTP 301 with HTTPS Location header.

![HTTP 301 with HTTPS Location header.](lab23-http-redirects-to-https-301.png)

### access restriction denied 403

Saved IPv4 deny rule and observed 403.

![Saved IPv4 deny rule and observed 403.](lab23-access-restriction-denied-403.png)

### access restriction removed recovery 200

Explicit Deny removal; Allow all restored and application 200.

![Explicit Deny removal; Allow all restored and application 200.](lab23-access-restriction-removed-recovery-200.png)

### final runtime and source hashes

Python 3.12, TLS minimum 1.2, Always On false, source/ZIP hashes.

![Python 3.12, TLS minimum 1.2, Always On false, source/ZIP hashes.](lab23-final-runtime-and-source-hashes.png)

### resource group deleted

Deletion followed by az group exists=false.

![Deletion followed by az group exists=false.](lab23-resource-group-deleted.png)

### cost filter no match

November 21 cost-filter search returns No items found; billing name redacted; broader totals are not Lab 23 cost.

![November 21 cost-filter search returns No items found; billing name redacted; broader totals are not Lab 23 cost.](lab23-cost-filter-no-match.png)

### Cost follow-up — November 22, 2026

November 2026 billing-account view filtered to the lab group(s). Actual headline --; Azure App Service, East US 2 and subscription breakdowns USD 0.00. The lab group is now available in the filter. Displayed service cost is USD 0.00; a final zero total is not established. Author-redacted billing identity; original amounts, date range and filters retained. Posted/displayed values are not final invoiced or cash costs.

![November 22 Lab 23 cost review](lab23-cost-review-2026-11-22.png)
