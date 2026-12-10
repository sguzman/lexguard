import Lexguard.Contract

namespace Lexguard.Google.Premium20260211

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"youtube-paid-us", "2026-02-11-us", id, "https://www.youtube.com/t/terms_paidservice", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

-- Selected original paraphrases of product-specific addendum.
def corpus : List ClauseEntry :=
  [ entry "premium-priority" "Premium / 1" .effect "User" "Premium additional terms prevail over general paid terms"
  , entry "premium-account" "Premium / 2" .duty "User" "Active Google account needed"
  , entry "premium-location" "Premium / 3" .effect "User" "Predominant use outside signup country may trigger termination"
  , entry "premium-individual" "Premium / 4.1" .prohibition "User" "No shared individual plan"
  , entry "premium-family" "Premium / 4.2" .effect "User" "Multiperson plans restricted to same household"
  , entry "premium-student" "Premium / 4.3" .effect "User" "Student eligibility up to four years with annual verification"
  , entry "premium-prepaid" "Premium / 4.4" .effect "User" "Prepaid access up to twenty-four months without renewal"
  , entry "premium-prepaid-refund" "Premium / 4.4" .effect "User" "Early termination via support without partial refund under terms"
  , entry "premium-trial" "Premium / 5" .effect "User" "Eligibility limits including one trial per payment method"
  , entry "premium-promo" "Premium / 6" .effect "User" "Full price after promotion"
  , entry "premium-experimental" "Premium / 7" .power "Google" "Change or remove experimental features without notice"
  , entry "premium-live-ads" "Premium / 7" .representation "Google" "Live events may contain advertisements"
  , entry "premium-method" "Premium / 8" .duty "User" "Maintain accepted payment method; local issuance may be required"
  , entry "premium-renewal" "Premium / 8" .effect "Google" "Recurring charge each billing period until cancellation"
  , entry "premium-suspension" "Premium / 9" .power "Google" "Restrict or cancel access for violations"
  , entry "premium-cancel" "Premium / 9" .right "User" "Cancel at period end; immediate cancellation and possible refund where law provides" ]

example : corpus.length = 16 := by decide

end Lexguard.Google.Premium20260211
