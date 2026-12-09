import Lexguard.California.CCPA2026

namespace Lexguard.California.Recording
open CCPA2026 (Fact)

inductive Result where
  | conditionalConflict | noConflictOnThisRule | outsideScope | unresolved
  deriving Repr, DecidableEq

-- Narrow recording branch: §632 confidential communications or §632.7
-- covered device communications. Consent may be established by legally
-- sufficient conduct; disclosure alone is not automatically consent.
def assess (covered intentionalRecording allPartiesConsent exceptionApplies : Fact) : Result :=
  match covered, intentionalRecording, allPartiesConsent, exceptionApplies with
  | .no, _, _, _ | _, .no, _, _ => .outsideScope
  | .yes, .yes, .yes, _ | .yes, .yes, _, .yes => .noConflictOnThisRule
  | .yes, .yes, .no, .no => .conditionalConflict
  | _, _, _, _ => .unresolved

theorem nonconsensualRecording :
    assess .yes .yes .no .no = .conditionalConflict := by rfl
theorem unknownConsent :
    assess .yes .yes .unknown .no = .unresolved := by rfl

end Lexguard.California.Recording
