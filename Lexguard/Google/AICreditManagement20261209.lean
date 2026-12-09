import Lexguard.Contract

namespace Lexguard.Google.AICreditManagement20261209

def entry (id locator : String) (k : NormKind) (action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"ai-credit-management-help", "observed-2026-12-09-en", id, "https://support.google.com/googleone/answer/16287445?hl=en", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := "Google", action := action }
  { source := ref, status := .unresolved, norms := [norm] }

def corpus : List ClauseEntry :=
  [ entry "credit-failure" "Tips" .representation "Failed AI activity does not ultimately reduce balance"
  , entry "credit-downgrade" "Tips" .representation "Purchased credits remain accessible when switching to unsupported plan"
  , entry "credit-usage" "Availability" .representation "Family members may see total but not individual credit activity" ]

example : corpus.length = 3 := by decide
end Lexguard.Google.AICreditManagement20261209
