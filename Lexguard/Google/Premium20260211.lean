import Lexguard.Contract

namespace Lexguard.Google.Premium20260211

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"youtube-paid-us", "2026-02-11-us", id, "https://www.youtube.com/t/terms_paidservice", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

def scopedEntry (id locator : String) (k : NormKind) (actor action : String)
    (conditions exceptions : List String) : ClauseEntry :=
  let base := entry id locator k actor action
  { base with norms := base.norms.map (fun n => { n with conditions := conditions, exceptions := exceptions }) }

-- Selected original paraphrases of product-specific addendum.
def corpus : List ClauseEntry :=
  [ entry "premium-priority" "Premium / 1" .effect "User" "Premium additional terms prevail over general paid terms"
  , scopedEntry "premium-account" "Premium / 2" .duty "User" "Have active Google account" ["Signing up for Premium"] []
  , scopedEntry "premium-location" "Premium / 3" .power "Google" "Terminate access" ["Predominant use outside signup territory OR attempted signup-country misrepresentation"] []
  , scopedEntry "premium-individual" "Premium / 4.1" .prohibition "User" "Use individual plan with multiple users on shared account" [] []
  , scopedEntry "premium-family" "Premium / 4.2" .effect "User" "Multi-person plan eligibility tied to family manager's household" ["Plan offered"] []
  , scopedEntry "premium-student" "Premium / 4.3" .effect "User" "Student plan eligibility up to four years with annual reverification" ["Full-time enrollment at approved institution", "Plan available in country"] ["Loss of eligibility may lead to another membership or regional expiry"]
  , entry "premium-prepaid" "Premium / 4.4" .effect "User" "Prepaid access up to twenty-four months without renewal"
  , entry "premium-prepaid-refund" "Premium / 4.4" .effect "User" "Early termination via support without partial refund under terms"
  , scopedEntry "premium-trial" "Premium / 5" .effect "User" "Trial eligibility limited to first-time subscribers and one trial per payment method" [] ["Workspace accounts may be ineligible except Individual edition"]
  , entry "premium-promo" "Premium / 6" .effect "User" "Full price after promotion"
  , scopedEntry "premium-experimental" "Premium / 7" .power "Google" "Update or remove experimental features without notice" [] []
  , entry "premium-live-ads" "Premium / 7" .representation "Google" "Live events may contain advertisements"
  , scopedEntry "premium-method" "Premium / 8" .duty "User" "Keep valid accepted payment instrument on file for purchase" ["Local issuance if required"] []
  , scopedEntry "premium-renewal" "Premium / 8" .effect "Google" "Charge stored instrument each billing period until cancellation" ["Recurring plan"] []
  , scopedEntry "premium-suspension" "Premium / 9" .power "Google" "Restrict, pause, cancel access or refuse signup" ["Violation of terms, applicable law or Google policies"] []
  , scopedEntry "premium-cancel" "Premium / 9" .right "User" "Cancel at any time effective at billing period end" [] ["Applicable law in certain territories permits immediate cancellation via support with possible refund"] ]

example : corpus.length = 16 := by decide

end Lexguard.Google.Premium20260211
