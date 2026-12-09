# Reusable Google agreement corpus

Approved deliverable: formalize Google's actual US agreements in Lean 4, with California applicability explicit. This is a research artifact in its own right, independent of the audit conclusions.

## Layers

1. Source/version registry: source URL, effective date as reported, retrieval metadata, byte hash, locale, party, user class, product and source offsets in a versioned extracted text.
2. Clause coverage: each segment classified as operative, non-normative, unresolved or not yet reviewed. Never treat absence of an encoded norm as absence of a contractual condition.
3. Norm layer: distinguish duties, prohibitions, permissions, powers, rights, exemptions, definitions, effects and other claims. Represent actor, action, conditions, exceptions, temporal and jurisdictional scope. The upstream UsLaw.Kernel.Norm vocabulary has text fields and legal locations; contract source IDs are a different namespace. An adapter will map the shared vocabulary without pretending a contract clause is a statutory location.
4. Semantic layer: typed predicates only where the interpretation is justified; keep uncertainty and alternative readings. Link each predicate to the source and review record. Separate contractual assertions from legal validity.
5. Audit layer: applicable legal authority and counterexamples/witnesses, explicitly parameterized over interpretation and applicability assumptions. Proofs are conditional on their premises.

## Deliverables

- Standalone Lean package with corpus modules organized by agreement and version; no dependence on a full upstream Lean build for basic use.
- Machine-readable provenance and coverage manifests, reproducible generators, fixtures and checks.
- Minimal source quotations where needed; do not redistribute entire corporate texts without a suitable basis. Publish references and original formal representations.
- Tests for source/coverage consistency, negative controls, exceptions and proof assumptions. No sorry or project-specific axioms in accepted proofs.

## Current state

The initial Lean types in Lexguard/Contract.lean are scaffolding, not encoded Google clauses and not yet compiler verified. The upstream revision is recorded in data/google/sources.json. Actual translation begins after capture/segmentation.
