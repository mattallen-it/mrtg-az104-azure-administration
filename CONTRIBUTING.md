# Repository maintenance

This repository documents the author's MRTG Azure labs. Completed lab records contain implementation details, observed results, sanitized evidence, and cleanup. Planned pages do not claim execution.

Documentation checks run with:

```bash
python3 scripts/check_docs.py
```

The checker validates relative Markdown file/image links, merge-conflict markers, top-level headings, and final newlines. It does not validate external URLs, anchors, rendering, sensitive information, or Azure behavior.


## Completed lab format

Validated labs use the same eight level-two headings, in this order:

1. Outcome
2. Business problem
3. Environment and decisions
4. Work performed
5. Validation results
6. Troubleshooting and lessons
7. Cleanup and costs
8. Evidence and limits

Use the shared AZ-104 and Validated badges only after the lab's demonstrated work has supporting evidence. Keep the outcome concise. Preserve the difference between configuration, observed behavior, operator confirmation, and untested assumptions. Use tables for exact settings and test results. Keep one representative screenshot in the results page and the complete file index in `screenshots/README.md`.

Each gallery must index every image in its folder and state the actual count. Keep specific capture notes when a filename or intermediate setting could be misread. Update the main badge, lab index and progress tracker together when a lab's status changes; the checker compares that badge count with the explicitly listed validated lab numbers. Partial labs remain outside that index and keep their own status. Use [the lab README template](templates/lab-readme.md) for the next completed lab; planned labs must continue to say Planned until execution is evidenced.

The checker also enforces the completed-lab section order, numbered result/gallery titles, common badges and review navigation, exactly one representative image, previous/next footers, published evidence counts, complete quick-index coverage and agreement between the validated count and completed index. It flags malformed table rows and skipped heading levels in every explicitly validated lab. Screenshots and Azure behavior still require human review.

## Editorial consistency

Start Outcome with one bold sentence describing the demonstrated result. Preserve dates, specific operations, negative tests and important qualifications in the following prose. Use the same eight sections across validated labs in the 01–52 series; do not replace a failure or an unresolved limitation with generic success wording.

After the navigation, state the actual published screenshot count and link optional checksum, source, artifact and handover files when present. End each results page with adjacent lab numbers and All labs. Each gallery starts with review links, the actual image count and a complete two-column Screenshot index; retain existing provenance and chronological notes under Capture notes.

During a polish-only change, preserve the bytes of screenshots, original scripts/templates, ZIPs and execution records. Keep dated cost snapshots and retained-resource exceptions intact. Do not infer current infrastructure state, permanent purge, immediate token invalidation or exam readiness from historical evidence.

## Planned continuation format

Labs 33–52 begin as Planned task cards, with numbered titles, the AZ-104/Planned badges, shared review links, and adjacent-lab navigation. Include the request, prerequisites, tasks, controlled fault, required evidence, knowledge check, cleanup/cost plan and pending execution record. Do not add empty evidence galleries or a Validated badge. Use the [execution worksheet](templates/lab-execution-record.md) when work begins.

Update the main count badge, validated index, continuation table, roadmap and progress statuses together as results change. The checker derives the series length from the badge, checks every numbered folder and compares status membership across the indexes. When moving a Planned lab to Validated, use the completed format and provide actual evidence.
