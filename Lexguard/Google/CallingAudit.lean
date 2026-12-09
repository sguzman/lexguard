import Lexguard.Federal.ArtificialVoice
import Lexguard.California.Recording
import Lexguard.Google.GeminiCalling20260924

namespace Lexguard.Google.CallingAudit
open Lexguard.California.CCPA2026 (Fact)

structure CallFacts where
  userConfirmed : Fact
  startDisclosure : Fact
  coveredArtificialCall : Fact
  calledPartyPriorConsent : Fact
  callException : Fact
  recordingScope : Fact
  intentionallyRecorded : Fact
  recordingConsent : Fact
  recordingException : Fact
  deriving Repr, DecidableEq

def federal (f : CallFacts) := Lexguard.Federal.ArtificialVoice.assess
  f.coveredArtificialCall .yes f.calledPartyPriorConsent f.callException

def california (f : CallFacts) := Lexguard.California.Recording.assess
  f.recordingScope f.intentionallyRecorded f.recordingConsent f.recordingException

-- User authorization and opening disclosure do not substitute for third-party
-- consent, and attribution to Google remains a separate legal question.
def disclosureOnly : CallFacts :=
  ⟨.yes,.yes,.yes,.unknown,.no,.yes,.yes,.unknown,.no⟩

theorem openingDisclosureNotPriorConsent :
    federal disclosureOnly = .unresolved := by decide
theorem openingDisclosureNotAllPartyConsent :
    california disclosureOnly = .unresolved := by decide
theorem missingPriorConsentWitness :
    federal { disclosureOnly with calledPartyPriorConsent := .no } =
      .conditionalConflict := by decide
theorem recordingRefusalWitness :
    california { disclosureOnly with recordingConsent := .no } =
      .conditionalConflict := by decide

end Lexguard.Google.CallingAudit
