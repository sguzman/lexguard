# G01 — Google agreement audit

Approved 2026-12-08: focus exclusively on Google before expansion. The original eight-stage roadmap remains the organizing framework, adapted to one company.

## Scope

Owner explicitly confirmed US generally with California specifically prioritized. First pass: US consumer-facing agreements, US federal and California law (including relevant regulations and controlling decisions). This is an initial research boundary, not a claim that only those laws govern Google. Start with the general terms and privacy policy. Expand within Google to major consumer services, including YouTube, Play, Chrome/ChromeOS, Gmail, Drive, Photos, Maps, Gemini, Google One, and consumer devices as applicable. Track legal entity, product, user class and country variant explicitly. Enterprise/developer agreements and other jurisdictions are deferred until the consumer pilot is validated; enumerate them as exclusions, not audited coverage. No non-Google targets.

## Stages

| Stage | Work | Exit evidence |
| --- | --- | --- |
| C01 Infrastructure | Versioned sources, provenance, deterministic clause IDs, upstream adapter, Rust CLI and Nix | Reproducible ingestion and tests; explicit source failures |
| C02 Google pilot | Current US general terms/privacy policy; clause extraction and candidate mapping | Every in-scope clause triaged, with citations or an explicit unknown |
| C03 Formal reasoning | Reusable Lean corpus of Google's terms and policies, typed norms and applicability predicates, Lean witnesses where appropriate | Independently buildable source-linked corpus; checked synthetic positive/negative/exception cases; reproducible witnesses |
| C04 Validation | Independently review candidate findings; benchmark against actual adjudicated outcomes where comparable | Labeled evaluation set, precision/recall where defensible, disagreement and false positives documented |
| C05 Google breadth | Inventory product-specific agreements and extend consumer corpus | Coverage matrix and completed triage for frozen in-scope documents |
| C06 Jurisdiction | Expand within Google to a bounded EU consumer comparison, then assess other jurisdictions | Applicability and coverage verified; no blanket cross-border conclusions |
| C07 Temporal research | Archived agreement versions against contemporaneous legal authority | Dated comparisons, explicit gaps; no invented effective dates |
| C08 Publication | Searchable report, reproducible datasets and methods | Reviewable report, source links, caveats, tests and documented reproduction |

## Gate for campaign completion

Freeze the source inventory and applicable jurisdiction/version scope before full audit. All documents within that freeze must be retrieved or explicitly recorded as unavailable, with no silent gaps; inaccessible material is not audited. Each retrieved in-scope clause has a disposition and a Lean representation (or explicit non-normative, unresolved or unsupported status), every candidate finding has traceable evidence and an independent review disposition, formal claims have checked proofs with explicit assumptions, and the report distinguishes coverage from conclusions. Publish reproducible methodology and bounded findings; report negative and inconclusive results too. No quota of violations. Scope changes must be documented. Other companies remain parked until the owner authorizes expansion after G01.

## Working order

C01 first, then narrow C02 vertical slice rather than constructing a comprehensive platform before testing a real clause. Iterate C03/C04 with the pilot, then broaden. Do not treat collection alone as completion.
