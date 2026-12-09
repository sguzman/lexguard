import Lexguard.California.CCPA2026

namespace Lexguard.Federal.ArtificialVoice
open Lexguard.California.CCPA2026 (Fact)

inductive Result where
  | conditionalConflict | noConflictOnThisRule | outsideScope | unresolved
  deriving Repr, DecidableEq

-- Narrow TCPA §227(b)(1)(A)(iii),(B) artificial-voice branch.
-- Scope includes relevant number, responsible initiator and jurisdiction;
-- exemptions and emergency purpose supplied independently.
def assess (coveredCall artificialVoice priorCalledPartyConsent exceptionApplies : Fact) : Result :=
  match coveredCall, artificialVoice, priorCalledPartyConsent, exceptionApplies with
  | .no, _, _, _ | _, .no, _, _ => .outsideScope
  | .yes, .yes, .yes, _ | .yes, .yes, _, .yes => .noConflictOnThisRule
  | .yes, .yes, .no, .no => .conditionalConflict
  | _, _, _, _ => .unresolved

theorem noPriorConsent :
    assess .yes .yes .no .no = .conditionalConflict := by rfl
theorem validPriorConsent :
    assess .yes .yes .yes .no = .noConflictOnThisRule := by rfl
theorem unknownNumberScope :
    assess .unknown .yes .no .no = .unresolved := by rfl
theorem exceptionUnresolved :
    assess .yes .yes .no .unknown = .unresolved := by rfl

end Lexguard.Federal.ArtificialVoice
