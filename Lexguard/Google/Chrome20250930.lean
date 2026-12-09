import Lexguard.Contract

namespace Lexguard.Google.Chrome20250930

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"chrome-terms", "2025-09-30-en", id, "https://www.google.com/chrome/terms/", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

-- Selected paraphrases; not complete passage review or legal conclusions.
def corpus : List ClauseEntry :=
  [ entry "chrome-incorporation" "Introduction" .effect "User"
      "Accept general and browser additional terms"
  , entry "chrome-executable" "Introduction" .effect "User"
      "Additional terms govern executable distributions"
  , entry "chrome-source" "Introduction" .representation "Google"
      "Most Chrome source available under separate open-source licenses"
  , entry "chrome-avc" "AVC" .permission "User"
      "Patent license covers personal or nonremunerated specified AVC encoding and decoding"
  , entry "chrome-avc-other" "AVC" .effect "User"
      "No other AVC patent permission implied" ]

example : corpus.length = 5 := by decide

end Lexguard.Google.Chrome20250930
