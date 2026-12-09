# Extraction protocol

Raw captures are validated before parsing. The pinned libxml2 parser is used offline with network access disabled. HTML and ARIA main landmarks are treated as a union; one node is required. If ambiguous or absent, fail closed and log aggregate selector counts only. Do not treat a guessed container or full body as verified agreement text.

Extraction metadata records raw SHA-256, region SHA-256, size, parser version and selector. Raw hashes can differ between retrievals because of non-substantive markup; this does not prove agreement changes. Region hashes also include markup and are not yet semantic version identifiers.

Next: extract ordered headings and paragraph/list blocks, normalize whitespace explicitly, compute UTF-8 byte offsets into a deterministic local text stream, and record hashes without publishing raw contract text. Review locale, effective date, omitted regions and provisional clause alignments before assigning source-backed IDs.

Evidence: baseline extraction fixture tests and Google Lean build passed at ee35674 (CI 48208592485); live Google main selector failed for both documents in run 48208592670. New ARIA support is unverified until CI and live probe finish.
