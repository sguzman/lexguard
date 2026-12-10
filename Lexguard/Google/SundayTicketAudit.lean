import Lexguard.California.AutomaticRenewal
import Lexguard.Google.SundayTicket20260211

namespace Lexguard.Google.SundayTicketAudit
open Lexguard.California.CCPA2026 (Fact)
open Lexguard.California.AutomaticRenewal (Assessment assess allFacts)

-- Regulation E 1005.10(e)(1); consumer credit scope is external.
def compulsoryEFT (creditCovered requiredPreauthorizedEFT exceptionApplies : Fact) : Assessment :=
  match creditCovered, exceptionApplies with
  | .no, _ | _, .yes => .outsideScope
  | .yes, .no => assess .yes (match requiredPreauthorizedEFT with
      | .yes => .no
      | .no => .yes
      | .unknown => .unknown)
  | _, _ => .unresolved

-- A protected public injunction must remain available in some forum.
-- Eligibility, construction of carve-out and actual forum availability
-- are inputs, not inferred from the mere presence of arbitration.
def publicRelief (protectedRelief arbitrationAvailable courtAvailable : Fact) : Assessment :=
  match protectedRelief with
  | .no => .outsideScope
  | .unknown => .unresolved
  | .yes => match arbitrationAvailable, courtAvailable with
      | .yes, _ | _, .yes => .satisfiesModeledRule
      | .no, .no => .conditionalConflict
      | _, _ => .unresolved

def defaultStatus (missedPayment formalNotice : Fact) : Fact :=
  allFacts [missedPayment,formalNotice]

def mlaArbitration (coveredBorrower coveredCredit : Fact) : Fact :=
  match coveredBorrower, coveredCredit with
  | .yes, .yes => .no
  | .no, _ | _, .no => .yes
  | _, _ => .unknown

theorem mandatoryDebitCredit : compulsoryEFT .yes .yes .no = .conditionalConflict := by decide
theorem alternativeMethod : compulsoryEFT .yes .no .no = .satisfiesModeledRule := by decide
theorem noAllForumWaiver : publicRelief .yes .no .yes = .satisfiesModeledRule := by decide
theorem allForumWaiver : publicRelief .yes .no .no = .conditionalConflict := by decide
theorem uncertainSeverance : publicRelief .yes .no .unknown = .unresolved := by decide
theorem noticeRequiredForDefault : defaultStatus .yes .no = .no := by decide
theorem defaultBothConditions : defaultStatus .yes .yes = .yes := by decide
theorem militaryException : mlaArbitration .yes .yes = .no := by decide

end Lexguard.Google.SundayTicketAudit
