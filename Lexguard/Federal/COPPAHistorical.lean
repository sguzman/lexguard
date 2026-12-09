import Lexguard.California.CCPA2026
namespace Lexguard.Federal.COPPAHistorical
open Lexguard.California.CCPA2026 (Fact Duty)
-- Narrow historical 2019 consent branch; scope and exceptions externally established.
def consentDuty (covered childPersonalInfoCollection exceptionApplies : Fact) : Duty :=
  match covered, childPersonalInfoCollection, exceptionApplies with
  | .no, _, _ | _, .no, _ | _, _, .yes => .notRequiredByRule
  | .yes, .yes, .no => .required
  | _, _, _ => .unresolved
theorem coveredCollection : consentDuty .yes .yes .no = .required := by rfl
theorem unknownException : consentDuty .yes .yes .unknown = .unresolved := by rfl
example : consentDuty .yes .yes .yes = .notRequiredByRule := by rfl
end Lexguard.Federal.COPPAHistorical
