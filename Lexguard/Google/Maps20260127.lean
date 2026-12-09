import Lexguard.Contract

namespace Lexguard.Google.Maps20260127

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"maps-terms", "2026-01-27-en", id, "https://www.google.com/help/terms_maps/", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

-- Selected paraphrases; not full semantic alignment.
def corpus : List ClauseEntry :=
  [ entry "maps-incorporation" "Introduction" .effect "User"
      "General terms and referenced legal notices apply"
  , entry "maps-integrations" "Introduction" .effect "User"
      "End-user terms also cover third-party integrations"
  , entry "maps-license" "1" .permission "User"
      "View, annotate and create mapping layers; display with attribution"
  , entry "maps-resale" "2.1" .prohibition "User"
      "Resale, redistribution and derivative services"
  , entry "maps-copy" "2.2" .prohibition "User"
      "Copying except permissions or applicable IP law"
  , entry "maps-bulk" "2.3" .prohibition "User"
      "Bulk downloads and feeds"
  , entry "maps-dataset" "2.4" .prohibition "User"
      "Augment datasets for competing mapping services"
  , entry "maps-navigation" "2.5" .prohibition "User"
      "Third-party real-time navigation or autonomous driving except authorized features"
  , entry "maps-risk" "3" .effect "User"
      "Assume risk of discrepancies with real conditions"
  , entry "maps-upload" "4" .effect "User"
      "General content license applies to submitted material"
  , entry "maps-local" "4" .exemption "User"
      "Exclusively local material outside content license"
  , entry "maps-government" "5" .effect "Government user"
      "Special jurisdiction and restricted-rights provisions" ]

example : corpus.length = 12 := by decide

end Lexguard.Google.Maps20260127
