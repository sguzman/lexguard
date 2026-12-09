import Lexguard.Contract

namespace Lexguard.Google.PhotosPolicies20261209

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"photos-policies", "observed-2026-12-09-en", id, "https://support.google.com/photos/answer/9292998?hl=en", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

-- Selected paraphrases; not full semantic alignment.
def corpus : List ClauseEntry :=
  [ entry "photos-scope" "Introduction" .effect "User"
      "Policies cover posted photos, comments and prints"
  , entry "photos-enforce" "Introduction" .power "Google"
      "Review reports; restrict, remove or refuse printing"
  , entry "photos-quota" "Introduction" .power "Google"
      "Reject uploads, compress or delete over-quota content"
  , entry "photos-public-interest" "Introduction" .permission "Google"
      "Make public-interest or educational exceptions"
  , entry "photos-hijack" "Account Hijacking" .prohibition "User"
      "Unauthorized account access"
  , entry "photos-inactive" "Account Inactivity" .power "Google"
      "May delete after two years of product inactivity"
  , entry "photos-report" "Report Abuse" .permission "User"
      "Report policy violations or legal issues" ]

example : corpus.length = 7 := by decide

end Lexguard.Google.PhotosPolicies20261209
