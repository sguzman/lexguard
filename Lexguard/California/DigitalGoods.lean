import Lexguard.California.CCPA2026

namespace Lexguard.California.DigitalGoods
open CCPA2026 (Fact)

inductive Result where
  | conditionalConflict | satisfiesModeledDisclosure | outsideScope | unresolved
  deriving Repr, DecidableEq

-- BPC 17500.6(b)(1)-(4), as enacted effective 2025-01-01.
-- The covered-offer fact includes seller, jurisdiction, digital-good class
-- and triggering ownership wording or rental juxtaposition.
def allFacts (fs : List Fact) : Fact :=
  if fs.contains .no then .no else if fs.all (· == .yes) then .yes else .unknown

def either (a b : Fact) : Fact :=
  match a,b with
  | .yes,_ | _,.yes => .yes
  | .no,.no => .no
  | _,_ => .unknown

structure Acknowledgment where
  atTransaction : Fact
  affirmative : Fact
  identifiesLicense : Fact
  completeRestrictions : Fact
  revocationDisclosureSatisfied : Fact
  separate : Fact
  deriving Repr, DecidableEq

def routeA (a : Acknowledgment) : Fact :=
  allFacts [a.atTransaction,a.affirmative,a.identifiesLicense,
    a.completeRestrictions,a.revocationDisclosureSatisfied,a.separate]

structure Notice where
  beforeTransaction : Fact
  conspicuous : Fact
  plainLanguageLicense : Fact
  accessFullTerms : Fact
  separate : Fact
  deriving Repr, DecidableEq

def routeB (b : Notice) : Fact :=
  allFacts [b.beforeTransaction,b.conspicuous,b.plainLanguageLicense,b.accessFullTerms,b.separate]

def assess (coveredOffer subscriptionOnly free irrevocable : Fact) (a : Acknowledgment) (b : Notice) : Result :=
  match coveredOffer, subscriptionOnly, free, irrevocable with
  | .no,_,_,_ | _,.yes,_,_ | _,_,.yes,_ | _,_,_,.yes => .outsideScope
  | .yes,.no,.no,.no =>
    match either (routeA a) (routeB b) with
    | .yes => .satisfiesModeledDisclosure
    | .no => .conditionalConflict
    | .unknown => .unresolved
  | _,_,_,_ => .unresolved

def absentA : Acknowledgment := ⟨.no,.no,.no,.no,.unknown,.no⟩
def embeddedOnly : Notice := ⟨.yes,.yes,.yes,.yes,.no⟩
def separateNotice : Notice := ⟨.yes,.yes,.yes,.yes,.yes⟩
def unknownNotice : Notice := ⟨.unknown,.unknown,.unknown,.unknown,.unknown⟩

theorem generalTermsAloneInsufficient :
    assess .yes .no .no .no absentA embeddedOnly = .conditionalConflict := by decide
theorem separateNoticeSuffices :
    assess .yes .no .no .no absentA separateNotice = .satisfiesModeledDisclosure := by decide
theorem permanentAccessException :
    assess .yes .no .no .yes absentA embeddedOnly = .outsideScope := by decide
theorem subscriptionException :
    assess .yes .yes .no .no absentA embeddedOnly = .outsideScope := by decide
theorem unknownCheckoutUnresolved :
    assess .yes .no .no .no absentA unknownNotice = .unresolved := by decide

end Lexguard.California.DigitalGoods
