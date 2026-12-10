import Lexguard.California.CCPA2026
import Lexguard.California.AutomaticRenewal

namespace Lexguard.Federal.ElectronicTransfers
open Lexguard.California.CCPA2026 (Fact)
open Lexguard.California.AutomaticRenewal (Assessment assess allFacts)

-- 15 USC 1693l: actual waiver of protected right, not merely a promise
-- about undisputed legitimate debt. Settlement is a distinct exception.
def waiver (coveredConsumer rightRestricted settlement : Fact) : Assessment :=
  match coveredConsumer, settlement with
  | .no, _ | _, .yes => .outsideScope
  | .yes, .no => assess .yes (match rightRestricted with
      | .yes => .no
      | .no => .yes
      | .unknown => .unknown)
  | _, _ => .unresolved

-- §1693e and Regulation E 1005.10(b): signed/authenticated writing
-- and copy, subject to applicable scope and exceptions.
def authorization (scope authenticatedWritten copyProvided : Fact) : Assessment :=
  assess scope (allFacts [authenticatedWritten,copyProvided])

-- §1005.10(d): supplied scope accounts for varying covered transfers;
-- range exception means valid consumer election and transfer within range.
def varyingNotice (scope validRangeException timelyWrittenNotice : Fact) : Assessment :=
  match validRangeException with
  | .yes => assess scope .yes
  | .no => assess scope timelyWrittenNotice
  | .unknown => if timelyWrittenNotice == .yes then assess scope .yes else .unresolved

theorem mandatoryRightWaived : waiver .yes .yes .no = .conditionalConflict := by decide
theorem qualifiedClauseUnresolved : waiver .yes .unknown .no = .unresolved := by decide
theorem settlementException : waiver .yes .yes .yes = .outsideScope := by decide
theorem noWaiver : waiver .yes .no .no = .satisfiesModeledRule := by decide
theorem missingAuthorizationCopy : authorization .yes .yes .no = .conditionalConflict := by decide
theorem varyingNoticeAbsent : varyingNotice .yes .no .no = .conditionalConflict := by decide
theorem permittedRange : varyingNotice .yes .yes .no = .satisfiesModeledRule := by decide
end Lexguard.Federal.ElectronicTransfers
