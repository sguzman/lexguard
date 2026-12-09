import Lexguard.Contract

namespace Lexguard.Google.StoragePolicy20261209

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"storage-policy", "observed-2026-12-09-en", id, "https://support.google.com/docs/answer/9312312/how-your-google-storage-works", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

-- Selected paraphrases; not full semantic alignment.
def corpus : List ClauseEntry :=
  [ entry "storage-eligibility" "If over quota for 2 years or longer" .power "Google"
      "Covered data eligible for deletion after two years over quota"
  , entry "storage-notice" "If over quota for 2 years or longer" .representation "Google"
      "Contact at least three months before eligibility"
  , entry "storage-cure" "If over quota for 2 years or longer" .representation "Google"
      "Opportunity to reduce usage or buy capacity"
  , entry "storage-export" "If over quota for 2 years or longer" .representation "Google"
      "Opportunity to download data before removal"
  , entry "storage-excluded" "How these policies apply to Google Sites, Google Keep & other apps" .exemption "Google"
      "Quota policy excludes Sites, Keep, Blogger and YouTube"
  , entry "storage-inactivity" "How these policies apply to Google Sites, Google Keep & other apps" .effect "Google"
      "Account inactivity policy separately applies"
  , entry "storage-supervised" "How these policies apply to supervised child accounts" .effect "User"
      "Supervised children cannot buy One membership" ]

example : corpus.length = 7 := by decide

end Lexguard.Google.StoragePolicy20261209
