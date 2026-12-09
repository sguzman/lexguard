import Lexguard.Contract

namespace Lexguard.Google.AIUse20241217

def entry (id locator : String) (k : NormKind) (action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"ai-prohibited-use", "2024-12-17-us", id, "https://policies.google.com/terms/generative-ai/use-policy?hl=en-US", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := "User or Google as applicable", action := action }
  { source := ref, status := .unresolved, norms := [norm] }

def corpus : List ClauseEntry :=
  [ entry "ai-illegal" "1" .prohibition "Dangerous or unlawful uses and rights violations"
  , entry "ai-security" "2" .prohibition "Compromise service security or bypass safeguards"
  , entry "ai-harm" "3" .prohibition "Specified harmful or explicit content uses"
  , entry "ai-deception" "4" .prohibition "Deceptive practices and misrepresentation"
  , entry "ai-exception" "Final paragraph" .permission "Discretionary exceptions for specified public-interest purposes" ]

example : corpus.length = 5 := by decide
end Lexguard.Google.AIUse20241217
