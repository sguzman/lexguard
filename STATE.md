# Project state — 2026-12-08

## Authorization
G01 Google only; US federal and California specifically, reusable Lean formalization. No other company until G01 completion and owner authorization.

## Completed
- Bootstrap docs and source registry; Rust acquisition utility, pinned stable Nix 26.11 (nix-pilot), Lean 4.35, pinned Lexifina upstream revisions.
- Baseline CI run 48200255246 on 9db67263904889486f9669e4fcf747b032d9a438 succeeded: cargo tests, Clippy, capture integrity fixture, initial Lean build.
- Official US terms re-read, effective 2026-07-30, including service change notice, term amendments, California governing law and reserved nonwaivable rights.
- First provisional Lean corpus: four source-located entries, six norms, two typed notice models, three general theorems and scenario checks. All entries unresolved until alignment and interpretation review; new compilation pending.
- Google capture probe 48201181749 succeeded for both US terms and privacy. Sanitized metadata persisted in data/google/capture-evidence-20261209.json; raw bytes ephemeral. CI 48201181785 failed only at final Lean provenance example (maximum recursion depth); Rust tests passed. Scoped maxRecDepth attempt failed in CI 48208208461 because a declaration doc comment preceded set_option. Changed it to ordinary comment; new CI pending. Capture rerun 48208208638 succeeded. Added pinned libxml2 main-region extraction, source-hash metadata, positive/missing/duplicate fixtures and live probe integration; no actual extraction verified yet.

## Next
1. Check new CI and live probe. Lean model already compiled successfully at ee35674; do not revisit the resolved recursion error. Inspect semantic main diagnostics if extraction fails; use only verified container selectors. Then segment clauses. Capture metadata already persisted; document content alignment remains pending.
2. Implement reproducible extraction, locale/effective date check, text offsets and stable clause identifiers; align provisional models. Establish durable local raw capture strategy without public redistribution.
3. Compare notice clauses with a narrow, verified federal/CA authority and explicit applicability, then expand Google general corpus. Lexifina adapter still pending.

## Verification
Prior baseline CI passed; live capture probe passed, new model CI failed at final provenance check. Lean fix verified: CI 48208592485 passed all checks, including Google model and initial extraction fixtures. Live probe 48208592670 failed at document region selection for both Google documents; capture itself succeeded. Updated extractor to accept a unique HTML/ARIA main landmark, with fail-closed aggregate structure diagnostics and additional fixtures. New CI and probe pending. Actual byte alignment not verified. No legal conflicts or statutory comparisons established. No human action required while development/CI can proceed.

## Latest correction
CI 48209024391 and probe 48209024246 failed because a JavaScript replacement string expanded shell dollar-quote syntax into an unmatched suffix, duplicating the script tail. Removed duplicate tail and restored IFS tab read. Both live acquisitions succeeded before this script error. New CI pending. Do not infer extraction failure from the last run; selector result was not recorded.

## Latest progress
CI 48209254766 and live extraction 48209254767 both passed. Persisted actual extraction evidence for terms and privacy. Added leaf-block segmentation and byte-offset/hash fixture, integrated into probe. New CI pending. Candidate blocks are not complete legal clauses; review coverage and source alignment before assigning final IDs. Next check segmentation, then align the pilot and start narrow legal comparison; do not rework acquisition unless actual failures require it.

## Latest progress
Live segmentation v1 produced 249 terms and 466 privacy candidate blocks (run 48210089610); persisted evidence marked unverified for UTF-8. CI 48210089558 failed the non-ASCII offset fixture. V2 queries original full HTML to preserve encoding metadata; exact byte fixture added. Four pilot source anchors added, matching unique normalized text blocks and emitting only metadata. Official Google terms anchor wording rechecked. V2 and alignment pending CI. Next: inspect actual outcomes, review matched offsets, begin statutory comparison with official CA sources (CLRA nonwaiver rule is a candidate, not yet verified against official current text). No findings yet.
