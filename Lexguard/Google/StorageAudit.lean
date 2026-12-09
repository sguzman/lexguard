import Lexguard.California.CCPA2026
import Lexguard.California.AutomaticRenewal
import Lexguard.Google.StoragePolicy20261209
import Lexguard.Google.One20261001
import Lexguard.Google.Maps20260127

namespace Lexguard.Google.StorageAudit
open Lexguard.California.CCPA2026 (Fact)
open Lexguard.California.AutomaticRenewal (allFacts)

inductive Result where
  | consistentOnModeledPolicy | conditionalDiscrepancy | outsideBranch | unresolved
  deriving Repr, DecidableEq

-- Over-quota deletion only, not inactivity, abuse, user deletion or
-- Android backup-specific expiry. Timing facts use the applicable calendar.
structure QuotaFacts where
  coveredContent : Fact
  quotaDeletionOccurred : Fact
  twoYearsOverQuota : Fact
  stillOverQuota : Fact
  noticeAtLeastThreeMonthsBeforeEligibility : Fact
  cureOpportunity : Fact
  exportOpportunity : Fact
  deriving Repr, DecidableEq

def compare (f : QuotaFacts) : Result :=
  match f.coveredContent, f.quotaDeletionOccurred with
  | .no, _ | _, .no => .outsideBranch
  | .yes, .yes =>
    match allFacts [f.twoYearsOverQuota,f.stillOverQuota,
      f.noticeAtLeastThreeMonthsBeforeEligibility,f.cureOpportunity,f.exportOpportunity] with
    | .yes => .consistentOnModeledPolicy
    | .no => .conditionalDiscrepancy
    | .unknown => .unresolved
  | _, _ => .unresolved

def qualifying : QuotaFacts := ⟨.yes,.yes,.yes,.yes,.yes,.yes,.yes⟩

theorem qualifyingDeletion : compare qualifying = .consistentOnModeledPolicy := by decide
theorem prematureQuotaDeletion :
    compare { qualifying with twoYearsOverQuota := .no } = .conditionalDiscrepancy := by decide
theorem correctedQuota :
    compare { qualifying with stillOverQuota := .no } = .conditionalDiscrepancy := by decide
theorem noExport :
    compare { qualifying with exportOpportunity := .no } = .conditionalDiscrepancy := by decide
theorem noticeUnknown :
    compare { qualifying with noticeAtLeastThreeMonthsBeforeEligibility := .unknown } = .unresolved := by decide
theorem uploadBlockNotDeletion :
    compare { qualifying with quotaDeletionOccurred := .no } = .outsideBranch := by decide

-- Cancellation does not establish duration of over-quota storage.
def afterCancellation : QuotaFacts := ⟨.unknown,.unknown,.unknown,.unknown,.unknown,.unknown,.unknown⟩
theorem cancellationAloneInsufficient : compare afterCancellation = .unresolved := by decide

-- Maps local-only content exception to general submitted-content license.
def localLicense (exclusivelyLocal submitted : Fact) : Fact :=
  match exclusivelyLocal, submitted with
  | .yes, .no => .no
  | .no, .yes => .yes
  | _, _ => .unknown

theorem localOnlyExcluded : localLicense .yes .no = .no := by rfl
theorem submittedContentLicense : localLicense .no .yes = .yes := by rfl

end Lexguard.Google.StorageAudit
