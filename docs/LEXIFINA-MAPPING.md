# Pinned Lexifina mapping

At revision 715f0c4dc28b577fc60adf6a6a27e456bdeb356d, verified 10 federal and 13 California section declarations. See data/law/lexifina-federal-sections.json and data/law/lexifina-california-sections.json. Exact source blobs and locators are recorded. California identifiers use two formats in different structure files; target declarations use unbracketed identifiers, explaining previous unsuccessful scans.

The upstream S modules declare section identity, force status and subdivision shape; R modules inspected are cross-reference lists, and C0 is coarse cross-reference validation, not normative rule coverage. These cannot be imported as if they were semantic rules. The Norm kernel schema supports such rules but the existence of instantiated Coverage for these particular authorities remains unverified. Next inspect actual coverage modules, not R files, and verify source versions against primary law. No current legal finding.
