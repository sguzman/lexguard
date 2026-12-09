import Lexguard.Google.Drive20251022
import Lexguard.Google.GeminiPrivacy20261116
import Lexguard.California.CCPA2026
import Lexguard.California.AutomaticRenewal

namespace Lexguard.Google.DriveGeminiAudit
open Lexguard.California.CCPA2026 (Fact Duty)
open Lexguard.California.AutomaticRenewal (allFacts)

-- Training and marketing are different purposes. Mere training does not
-- establish marketing-campaign use; scope and provenance must be established.
def driveMarketing (coveredContent campaignUse : Fact) : Fact :=
  allFacts [coveredContent, campaignUse]

inductive TrainingRule where
  | promisedNoTraining | mayTrainUnderSettings | unresolved
  deriving Repr, DecidableEq

-- Narrow future-chat training promise; excludes audio-specific controls,
-- avatar, notebook and anonymized-data branches.
def chatTraining (temporary historyEnabled feedbackSubmitted : Fact) : TrainingRule :=
  match temporary, historyEnabled, feedbackSubmitted with
  | .yes, _, _ => .promisedNoTraining
  | .no, .no, .no => .promisedNoTraining
  | .no, .no, .yes => .mayTrainUnderSettings
  | .no, .yes, _ => .mayTrainUnderSettings
  | _, _, _ => .unresolved

-- User-interface deletion and a statutory verifiable deletion request are
-- separate events. Retained human-reviewed data may still be personal data.
def retainedDataDuty (covered collectedFromConsumer verifiable lawfulException : Fact) : Duty :=
  Lexguard.California.CCPA2026.deletionDuty covered collectedFromConsumer verifiable lawfulException

theorem coveredMarketingConflict : driveMarketing .yes .yes = .yes := by decide
theorem unknownCampaignUse : driveMarketing .yes .unknown = .unknown := by decide
theorem temporaryNoTraining (h f : Fact) : chatTraining .yes h f = .promisedNoTraining := by rfl
theorem disabledNoFeedback : chatTraining .no .no .no = .promisedNoTraining := by rfl
theorem feedbackException : chatTraining .no .no .yes = .mayTrainUnderSettings := by rfl
theorem unknownFeedbackUnresolved : chatTraining .no .no .unknown = .unresolved := by rfl
theorem retentionPolicyNotStatutoryException :
    retainedDataDuty .yes .yes .yes .unknown = .unresolved := by rfl
theorem verifiedDeletionWithoutException :
    retainedDataDuty .yes .yes .yes .no = .required := by rfl

end Lexguard.Google.DriveGeminiAudit
