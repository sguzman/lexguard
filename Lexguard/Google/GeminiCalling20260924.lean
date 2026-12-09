import Lexguard.Contract

namespace Lexguard.Google.GeminiCalling20260924

def entry (id locator : String) (k : NormKind) (actor action : String) : ClauseEntry :=
  let ref : ClauseRef := ⟨"gemini-agentic-calling", "2026-09-24-us", id, "https://policies.google.com/terms/generative-ai/gemini-agentic-calling?hl=en-US", none, locator⟩
  let norm : ContractNorm := { source := ref, kind := k, actor := actor, action := action }
  { source := ref, status := .unresolved, norms := [norm] }

-- Selected paraphrases; not complete passage review or legal conclusions.
def corpus : List ClauseEntry :=
  [ entry "calling-incorporation" "Introduction" .effect "User"
      "Accept general terms, AI prohibited use policy and calling terms"
  , entry "calling-number" "1 / Feature Description" .representation "Google"
      "Assistant places calls using user's number"
  , entry "calling-law" "2 / Mandatory Disclosures" .duty "User"
      "Comply with applicable telecommunications rules"
  , entry "calling-disclosure" "2 / Mandatory Disclosures" .duty "Google"
      "Automatically identify AI and recording at call start"
  , entry "calling-bypass" "2 / Mandatory Disclosures" .prohibition "User"
      "Do not defeat automatic disclosure"
  , entry "calling-identity" "2 / Mandatory Disclosures" .duty "User"
      "Supply accurate identification and contact details"
  , entry "calling-personal" "3 / Prohibited Use Cases" .prohibition "User"
      "No nonpersonal calls on behalf of businesses or agencies"
  , entry "calling-emergency" "3 / Prohibited Use Cases" .prohibition "User"
      "No emergency calls"
  , entry "calling-health" "3 / Prohibited Use Cases" .prohibition "User"
      "No transmission of personal or sensitive health data"
  , entry "calling-spam" "3 / Prohibited Use Cases" .prohibition "User"
      "No bulk commercial, political or unsolicited telemarketing calls"
  , entry "calling-termination" "4 / Termination and Liability" .power "Google"
      "Immediate suspension or termination for violations"
  , entry "calling-indemnity" "4 / Termination and Liability" .duty "User"
      "Indemnify for third-party proceedings arising from unlawful use to extent lawful"
  , entry "calling-error" "5 / Limitations of AI" .effect "Google"
      "Disclaim task-success guarantee and responsibility for AI errors"
  , entry "calling-fees" "6 / Carrier Usage and Fees" .duty "User"
      "Bear applicable carrier costs" ]

example : corpus.length = 14 := by decide

end Lexguard.Google.GeminiCalling20260924
