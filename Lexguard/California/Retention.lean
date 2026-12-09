import Lexguard.California.CCPA2026
import Lexguard.California.AutomaticRenewal

namespace Lexguard.California.Retention
open CCPA2026 (Fact)
open AutomaticRenewal (Assessment allFacts assess)

-- §1798.100(a)(3),(c). Duration is a factual input, not a universal
-- numerical maximum. Scope includes personal information and applicability.
def assessRetention (scope necessaryDuration proportionate compatiblePurpose : Fact) : Assessment :=
  assess scope (allFacts [necessaryDuration, proportionate, compatiblePurpose])

def retentionNotice (scope categoryPeriodOrCriteria atOrBeforeCollection : Fact) : Assessment :=
  assess scope (allFacts [categoryPeriodOrCriteria,atOrBeforeCollection])

theorem excessiveDuration :
    assessRetention .yes .no .yes .yes = .conditionalConflict := by decide
theorem unspecifiedNecessity :
    assessRetention .yes .unknown .yes .yes = .unresolved := by decide
theorem disclosedDurationNotNecessity :
    retentionNotice .yes .yes .yes = .satisfiesModeledRule ∧
    assessRetention .yes .unknown .unknown .yes = .unresolved := by decide
theorem incompatiblePurpose :
    assessRetention .yes .yes .yes .no = .conditionalConflict := by decide

end Lexguard.California.Retention
