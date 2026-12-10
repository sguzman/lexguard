import Lexguard.Contract

namespace Lexguard.Google.Drive20251022

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"drive-terms", "2025-10-22-en", id, "https://www.google.com/drive/terms-of-service/", none, locator⟩
  let exc : List String := if id == "drive-notice" || id == "drive-reasons" then
    ["Harm or liability", "Law or enforcement order", "Compromise investigation", "Service operation, integrity or security"] else []
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action, exceptions := exc }
  { source := ref, status := .unresolved, norms := [norm] }

-- Selected paraphrases; not complete passage review or legal conclusions.
def corpus : List ClauseEntry :=
  [ entry "drive-incorporation" "Introduction" .effect "User"
      "Accept both general terms and Drive additional terms"
  , entry "drive-privacy-status" "Introduction" .effect "Google"
      "Privacy policy not itself part of these terms"
  , entry "drive-ownership" "1 / Your Content" .representation "Google"
      "Does not claim ownership of stored user content"
  , entry "drive-license" "1 / Your Content" .permission "Google"
      "Purpose-limited license to operate and improve Drive"
  , entry "drive-control" "1 / Your Content" .effect "User"
      "Content owner controls use"
  , entry "drive-private" "1 / Your Content" .representation "Google"
      "Individual-drive files private until shared"
  , entry "drive-transfer" "1 / Your Content" .permission "User"
      "Share content or transfer control"
  , entry "drive-inheritance" "1 / Your Content" .effect "User"
      "Content inherits shared folder permissions and potentially ownership"
  , entry "drive-disclosure" "1 / Your Content" .representation "Google"
      "Disclosure limited to privacy-policy circumstances"
  , entry "drive-marketing" "1 / Your Content" .prohibition "Google"
      "No marketing or promotional campaign use of user content"
  , entry "drive-review" "2 / Program Policies" .permission "Google"
      "May inspect for illegality or policy breaches"
  , entry "drive-removal" "2 / Program Policies" .power "Google"
      "Remove or hide content reasonably believed unlawful or violating policies"
  , entry "drive-no-review-duty" "2 / Program Policies" .effect "Google"
      "No assurance of actual content review"
  , entry "drive-notice" "3 / Account Suspension and Termination" .duty "Google"
      "Advance notice when reasonably feasible subject to common exceptions"
  , entry "drive-reasons" "3 / Account Suspension and Termination" .duty "Google"
      "Explain action and provide response opportunity subject to listed exceptions"
  , entry "drive-suspend" "3 / Account Suspension and Termination" .power "Google"
      "Suspend access or delete account on specified grounds"
  , entry "drive-appeal" "3 / Account Suspension and Termination" .right "User"
      "Appeal suspected erroneous account action" ]

example : corpus.length = 17 := by decide

end Lexguard.Google.Drive20251022
