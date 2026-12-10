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

-- 32 CFR 232.3(f): the installment threshold is strictly greater than four.
-- Written agreement, actual finance charge, creditor status, personal purpose,
-- and exclusions are independently evidenced; no automatic equivalence to EFTA.
def mlaCreditTrigger (financeCharge writtenAgreement : Fact) (installments : Option Nat) : Fact :=
  let countTrigger := allFacts [writtenAgreement, match installments with
    | none => .unknown
    | some n => if n > 4 then .yes else .no]
  match financeCharge, countTrigger with
  | .yes, _ | _, .yes => .yes
  | .no, .no => .no
  | _, _ => .unknown

-- protectedAtAgreement is not current military status. Statutory
-- 10 USC 987(f)(4) explicitly protects qualifying former covered borrowers.
def mlaArbitrationAssessment (protectedAtAgreement creditor personalPurpose
    creditTrigger exclusionsAbsent creditDispute compelled : Fact) : Assessment :=
  let scope := allFacts [protectedAtAgreement, creditor, personalPurpose,
    creditTrigger, exclusionsAbsent, creditDispute]
  assess scope (match compelled with
    | .yes => .no
    | .no => .yes
    | .unknown => .unknown)

theorem fourNoFinance : mlaCreditTrigger .no .yes (some 4) = .no := by decide
theorem fiveWritten : mlaCreditTrigger .no .yes (some 5) = .yes := by decide
theorem financeChargeIndependent : mlaCreditTrigger .yes .no (some 1) = .yes := by decide
theorem countNotKnown : mlaCreditTrigger .no .yes none = .unknown := by decide
theorem unwrittenNoFinance : mlaCreditTrigger .no .no (some 12) = .no := by decide
theorem mlaCompelled : mlaArbitrationAssessment .yes .yes .yes .yes .yes .yes .yes = .conditionalConflict := by decide
theorem mlaCarveout : mlaArbitrationAssessment .yes .yes .yes .yes .yes .yes .no = .satisfiesModeledRule := by decide
theorem mlaUnknownScope : mlaArbitrationAssessment .yes .unknown .yes .yes .yes .yes .yes = .unresolved := by decide
theorem mlaExcludedCredit : mlaArbitrationAssessment .yes .yes .yes .yes .no .yes .yes = .outsideScope := by decide
theorem mlaUnrelatedDispute : mlaArbitrationAssessment .yes .yes .yes .yes .yes .no .yes = .outsideScope := by decide
theorem eftUnknownRequirement : compulsoryEFT .yes .unknown .no = .unresolved := by decide
theorem eftException : compulsoryEFT .yes .yes .yes = .outsideScope := by decide

end Lexguard.Google.SundayTicketAudit
