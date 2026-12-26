# Lab 37 — Prove a SAS was revoked

![AZ-104](https://img.shields.io/badge/Exam-AZ--104-0078D4) ![Planned](https://img.shields.io/badge/Status-Planned-6C757D)

[Portfolio](../../README.md) · [All labs](../../docs/progress.md) · [Continuation roadmap](../../docs/continuation-roadmap.md) · [Cost ledger](../../docs/cost-ledger.md)

**Status: Planned. No implementation or validation result has been recorded.**

**Focus:** Storage  
**Builds on:** Labs 14  
**Cost mode:** B  
**Timebox:** 75-90 minutes

## MRTG request

A temporary document link was shared with the wrong fictional recipient. Demonstrate revocation while keeping the experiment capable of proving its cause.

## Prerequisites

Disposable Blob account/container, one synthetic file, ability to create service SAS and stored access policy; keys and SAS remain private.

## Tasks

1. Create a read-only service SAS tied to a uniquely named stored access policy. Use a validity window comfortably longer than the short revocation test.
2. Record a successful GET and denied write. Confirm the tested link references the intended policy without publishing the signature.
3. Delete/change that policy identifier, leave the storage firewall and blob unchanged, and retry the same unexpired SAS with a new network request.
4. Run a separate valid authorization control against the same blob. Record response codes, storage error details and UTC times; allow for policy propagation.
5. Compare this mechanism with user delegation SAS and account SAS. Stored access policies do not apply to either; document their different revocation paths without testing against shared resources.

## Controlled fault

A 403 is observed after several simultaneous changes. Repeat with one independent variable so expiry or networking cannot masquerade as policy revocation.

## Completion evidence

Successful pre-revocation GET, denied post-revocation GET before expiry, working control access, unchanged network state and redacted event timeline.

## Knowledge check

- Which SAS type supports a stored access policy?
- What evidence distinguishes revocation from expiry?
- What is the blast radius of rotating an account key?

## Cleanup and cost

Delete the policy and account; remove private local links/keys from shell artifacts as appropriate. Never store live SAS strings in screenshots or Git.

## Official implementation companions

[Stored access policies](https://learn.microsoft.com/en-us/rest/api/storageservices/define-stored-access-policy) | [User delegation SAS](https://learn.microsoft.com/en-us/rest/api/storageservices/create-user-delegation-sas)

## Execution record

Use the [execution record template](../../templates/lab-execution-record.md) when beginning execution. Convert the completed account to the [results format](../../templates/lab-readme.md) after evidence review. All validation results remain Pending until tested.

[← Lab 36](../lab-36-inventory-cost-and-administration-with-two-shells/README.md) · [All labs](../../docs/progress.md) · [Lab 38 →](../lab-38-storage-retention-and-tiering-under-a-time-limit/README.md)
