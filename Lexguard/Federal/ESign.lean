import Lexguard.California.AutomaticRenewal

namespace Lexguard.Federal.ESign
open Lexguard.California.CCPA2026 (Fact)
open Lexguard.California.AutomaticRenewal (Assessment assess allFacts)

-- Scope includes covered consumer transaction, legally required writing,
-- applicability of E-SIGN and no relevant exclusion or prior-consent exception.
-- Each input is an external fact, not inferred from a contractual recital.
def writtenDisclosure (scope affirmativeConsent unwithdrawn preConsentStatement
    technicalRequirements electronicAccessDemonstrated : Fact) : Assessment :=
  assess scope (allFacts [affirmativeConsent, unwithdrawn, preConsentStatement,
    technicalRequirements, electronicAccessDemonstrated])

-- 7001(c)(1)(B): four disclosure categories, clear/conspicuous and prior.
def consentStatement (clearPrior paperAndWithdrawal consentScope contactProcedure
    paperCopyProcedure : Fact) : Fact :=
  allFacts [clearPrior, paperAndWithdrawal, consentScope, contactProcedure, paperCopyProcedure]

-- 7001(c)(2)(B) specifically covers pre-E-SIGN laws requiring receipt verification.
def receiptMethod (scope verificationRequired verificationProvided : Fact) : Assessment :=
  assess (allFacts [scope, verificationRequired]) verificationProvided

-- 7001(c)(1)(D): separate duties following material technical-access risk.
def changedRequirements (scope materialRisk revisedRequirements withdrawalDisclosure
    accessRequirements reconfirmedAccess : Fact) : Assessment :=
  assess (allFacts [scope, materialRisk])
    (allFacts [revisedRequirements, withdrawalDisclosure, accessRequirements, reconfirmedAccess])

-- 7001(c)(4): prospective effect of withdrawal; prior record validity requires
-- compliant original delivery. This does not decide the validity of the contract.
def priorRecordPreserved (originalCompliant beforeEffectiveWithdrawal : Fact) : Fact :=
  allFacts [originalCompliant, beforeEffectiveWithdrawal]

theorem completeConsent : writtenDisclosure .yes .yes .yes .yes .yes .yes = .satisfiesModeledRule := by decide
theorem absentAccessConfirmation : writtenDisclosure .yes .yes .yes .yes .yes .no = .conditionalConflict := by decide
theorem withdrawnConsent : writtenDisclosure .yes .yes .no .yes .yes .yes = .conditionalConflict := by decide
theorem uncertainWritingScope : writtenDisclosure .unknown .yes .yes .yes .yes .yes = .unresolved := by decide
theorem ordinaryMessage : writtenDisclosure .no .no .no .no .no .no = .outsideScope := by decide
theorem missingPaperProcedure : consentStatement .yes .yes .yes .yes .no = .no := by decide
theorem deemedReceiptInsufficient : receiptMethod .yes .yes .no = .conditionalConflict := by decide
theorem noSpecificVerification : receiptMethod .yes .no .no = .outsideScope := by decide
theorem technicalChangeRequiresRenewal : changedRequirements .yes .yes .yes .yes .yes .no = .conditionalConflict := by decide
theorem noMaterialRisk : changedRequirements .yes .no .no .no .no .no = .outsideScope := by decide
theorem priorCompliantRecord : priorRecordPreserved .yes .yes = .yes := by decide
theorem priorUnknownRecord : priorRecordPreserved .unknown .yes = .unknown := by decide

end Lexguard.Federal.ESign
