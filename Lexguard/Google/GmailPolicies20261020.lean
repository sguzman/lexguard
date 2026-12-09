import Lexguard.Contract

namespace Lexguard.Google.GmailPolicies20261020

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"gmail-policies", "2026-10-20-en", id, "https://support.google.com/mail/answer/16734397", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

-- Selected paraphrases; not full semantic alignment.
def corpus : List ClauseEntry :=
  [ entry "gmail-consumer" "Introduction" .effect "User"
      "Consumer general terms; organizational contracts differ"
  , entry "gmail-review" "Introduction" .power "Google"
      "Investigate reported abuses and restrict access"
  , entry "gmail-tailor" "Introduction" .representation "Google"
      "Typical investigations limited to reported abuse"
  , entry "gmail-appeal" "Introduction" .right "User"
      "Seek review of erroneous disablement"
  , entry "gmail-quota" "Introduction" .power "Google"
      "Block incoming and outgoing mail above quota"
  , entry "gmail-delete" "Introduction" .power "Google"
      "Delete content for unresolved quota excess"
  , entry "gmail-report" "Report abuse" .permission "User"
      "Report general abuse or copyright violations" ]

example : corpus.length = 7 := by decide

end Lexguard.Google.GmailPolicies20261020
