# Completed lab README template

Use this structure when documenting completed work. Replace every placeholder and confirm the evidence before adding a Validated badge. Planned pages remain Planned. See [repository maintenance](../CONTRIBUTING.md).

```markdown
# Lab NN — Descriptive task title

[AZ-104 badge] [Validated badge after evidence review]

[Portfolio] · [All labs] · [Evidence gallery] · [Cost ledger]

**Published evidence:** N screenshots · [Checksums, source files, artifacts or handover when present].

## Outcome

Lead with a bold sentence stating the demonstrated result. Follow with the execution date, context and most important limits where relevant. Preserve the distinction between guided and independent work.

## Business problem

Explain the requirement and the access or operational boundary being tested.

## Environment and decisions

Record resources, identities, role scopes, network paths and configuration choices.

## Work performed

Describe completed actions in execution order. Separate intermediate settings from final state.

## Validation results

Use a table: test, observed result, and evidence or limitation. Preserve failed tests and recovery.

## Troubleshooting and lessons

Record the symptom, corrective action and retest. Label an unconfirmed cause as unknown.

## Cleanup and costs

State what was removed, what remained, how cleanup was checked, and the cost review's date and scope.

## Evidence and limits

Include one representative screenshot and link the complete gallery. State what was not tested.

[← Lab NN] · [All labs] · [Lab NN →]
```

Use the same numbered title, badges, review navigation, evidence count and previous/next footer as the existing lab pages. Omit the previous link for Lab 01 and next link for Lab 52. Include exactly one representative image in the results page; other result images can be links to the gallery. Link optional checksums/source/artifact/handover files only when they exist.

Each gallery uses `# Lab NN — Evidence gallery`, links to lab results, portfolio, all labs and the cost ledger, then states `**N published screenshots.**`. A `## Screenshot index` table links every published image with its existing observation and scope. Preserve provenance, chronology, redaction notes, failures and later cost snapshots under `## Capture notes`; use lower-level headings beneath it.

Editing documentation must not change screenshot, original source, archive or execution-record bytes. A dated posted-cost observation is not a final invoice, missing cost is not zero, a configuration review is not runtime proof, and operator confirmation is not an independently captured test. Do not add credentials, tokens, private keys, subscription IDs, personal billing details, or unreviewed screenshots.
