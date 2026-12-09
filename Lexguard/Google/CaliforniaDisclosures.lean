import Lexguard.Google.Privacy20261130
import Lexguard.California.CCPA2026

namespace Lexguard.Google.CaliforniaDisclosures
open Lexguard.California.CCPA2026
open Lexguard.Google.Privacy20261130 (entry)

def corpus : List ClauseEntry :=
  [ entry "privacy-ca-no-sale" "U.S. state law requirements / disclosure bullet" [
      (.representation, "Google does not sell personal information", [])]
  , entry "privacy-ca-no-sharing" "U.S. state law requirements / disclosure bullet" [
      (.representation, "Google does not engage in CCPA-defined sharing of personal information", [])]
  , entry "privacy-ca-sensitive" "U.S. state law requirements / consumer rights" [
      (.representation, "Use sensitive personal information supplied by users only for CCPA-permitted purposes", [])]
  , entry "privacy-ca-rights" "U.S. state law requirements / consumer rights" [
      (.representation, "Recognize access, correction, deletion and nondiscrimination rights under applicable state law", [])]
  , entry "privacy-ca-anonymization" "U.S. state law requirements / retention bullet" [
      (.representation, "Maintain measures against reidentification of anonymized data", [])] ]

inductive Finding where
  | conditionalContradiction | noContradictionForFlow | unresolved
  deriving Repr, DecidableEq

-- The universal no-sharing representation is contradicted by one verified
-- in-scope statutory sharing flow. This alone is not a legal violation finding.
def compareNoSharing (flowInStatementScope : Fact) (classification : Fact) : Finding :=
  match flowInStatementScope, classification with
  | .yes, .yes => .conditionalContradiction
  | .yes, .no => .noContradictionForFlow
  | _, _ => .unresolved

theorem qualifyingFlowContradicts :
    compareNoSharing .yes (sharing .yes .yes .yes .no) = .conditionalContradiction := by rfl

theorem unknownRecipientUnresolved :
    compareNoSharing .yes (sharing .yes .unknown .yes .no) = .unresolved := by rfl

theorem unknownStatementScopeUnresolved (f : Fact) :
    compareNoSharing .unknown f = .unresolved := by cases f <;> rfl

-- Current investigation has not verified any qualifying flow.
def currentAssessment : Finding := compareNoSharing .unknown .unknown
example : currentAssessment = .unresolved := by rfl

end Lexguard.Google.CaliforniaDisclosures
