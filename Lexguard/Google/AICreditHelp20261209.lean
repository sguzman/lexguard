import Lexguard.Contract

namespace Lexguard.Google.AICreditHelp20261209

def entry (id locator : String) (k : NormKind) (action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"ai-credit-purchase-help", "observed-2026-12-09-en", id, "https://support.google.com/googleone/answer/17103110?hl=en", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := "Google", action := action }
  { source := ref, status := .unresolved, norms := [norm] }

def corpus : List ClauseEntry :=
  [ entry "credit-eligible" "Purchase AI credits" .representation "One-time purchases limited to eligible plans and markets"
  , entry "credit-auto" "Set up and manage auto-reload" .representation "Balance threshold triggers automatic purchase"
  , entry "credit-auto-age" "Set up and manage auto-reload" .representation "Automatic reload requires age eighteen or above"
  , entry "credit-auto-confirm" "Set up auto-reload" .representation "Separate setup and confirmation for automatic purchases"
  , entry "credit-auto-cancel" "Cancel auto-reload" .representation "Provide plan cancellation and confirmation"
  , entry "credit-auto-limit" "Understand spend limits and notifications" .representation "Limit automatic reloads to five per day and notify on reload"
  , entry "credit-auto-change" "Manage auto-reload settings" .representation "Change settings by replacing existing reload plan" ]

example : corpus.length = 7 := by decide
end Lexguard.Google.AICreditHelp20261209
