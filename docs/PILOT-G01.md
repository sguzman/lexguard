# First source-reading slice — Google US terms

Status: source text inspected 2026-12-08 using official public pages; no raw capture or stable offsets yet. The following are original paraphrases, not final legal interpretations or findings. They are now represented in a provisional Lean corpus and will be linked to byte-backed clause records after ingestion.

- Source: https://policies.google.com/terms?hl=en-US
- Version identified on page: effective July 30, 2026; country United States.
- Counterparty listed: Google LLC.
- Privacy policy: https://policies.google.com/privacy?hl=en-US — effective November 30, 2026.

## Pilot A — material service changes

Locator: Your relationship with Google / What you can expect from us / Develop, improve, and update Google services, final paragraph.

Interpretation candidates:
1. Google commits to reasonable prior notice when a material service modification negatively affects use, or a service is discontinued.
2. Urgent cases are exceptions to the notice commitment; the examples concern abuse prevention, legal requirements, security and operability. The list is illustrative, not necessarily exhaustive.
3. Google also commits to a content export opportunity via Takeout, subject to relevant law and policies; applicability and relation to the urgent-case exception require review.

Do not encode this as an unrestricted power to change terms without notice. The paragraph concerns changes to services; the separate amendment clause concerns changes to terms.

Pilot checks: trigger present/absent; urgency present/absent/unknown; reasonableness unresolved; service-specific override or additional duty; availability of export. First compare against selected verified consumer-protection authority, not a blanket assertion that the contract is illegal.

## Pilot B — content licensing

Locator: Content in Google services / License / What’s covered, What’s not covered, Scope and Rights. Inspect whole license including purpose and duration before encoding any operative grant.

## Next

Capture raw official sources, extract verified text with offsets, assign stable clause IDs, and model pilot A in Lean with explicit assumptions. Record legal authorities only after verifying their scope and official text.

## Additional source-reading slice

The material-amendment notice/review promise is separate from service modification notice; it has distinct exceptions for a new service/feature launch and urgent situations. The governing-law paragraph selects California law and Santa Clara County courts. The introductory paragraph of About these terms expresses intent to preserve nonwaivable rights. These must be read together with service-specific priority and applicable mandatory law. No conclusion about enforceability is made.

Lean module: Lexguard/Google/Terms20260730.lean. Four provisional clause entries and six norms; conditional Boolean models for two notice commitments, three general theorems and eight scenario checks plus provenance consistency. Unknown facts must not be treated as false. Export and legal enforceability remain unresolved. Compilation of this new module is pending.
