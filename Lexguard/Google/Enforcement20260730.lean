import Lexguard.Google.Terms20260730

namespace Lexguard.Google.Enforcement20260730
open Terms20260730

def procedure : ClauseRef := source "provisional-enforcement-procedure" "Taking action in case of problems / introductory paragraph"
def removal : ClauseRef := source "provisional-content-removal" "Taking action in case of problems / Removing your content"
def suspension : ClauseRef := source "provisional-account-suspension" "Taking action in case of problems / Suspending or terminating your access"
def appeals : ClauseRef := source "provisional-account-appeal" "Taking action in case of problems / appeal paragraph"

def corpus : List ClauseEntry :=
  [ { source := procedure, status := .unresolved, norms := [
      { source := procedure, kind := .duty, actor := "Google", action := "Advance notice where reasonably possible, reasons and opportunity to address issue", exceptions := ["Harm or liability", "Law or enforcement order", "Investigation", "Service operation, integrity or security"] }] }
  , { source := removal, status := .unresolved, norms := [
      { source := removal, kind := .power, actor := "Google", action := "Remove some or all user content", conditions := ["Content breaches general or additional terms or policies, violates law, or could harm users, third parties or Google", "In accordance with law"] }] }
  , { source := suspension, status := .unresolved, norms := [
      { source := suspension, kind := .power, actor := "Google", action := "Suspend or terminate access or delete account", conditions := ["Material or repeated breach of terms or policies, legal requirement or court order, or conduct causing harm or liability to a user, third party or Google"] }] }
  , { source := appeals, status := .unresolved, norms := [
      { source := appeals, kind := .permission, actor := "User", action := "Appeal believed erroneous suspension or termination", conditions := ["User believes action erroneous"] }] } ]

structure Grounds where
  materialOrRepeatedBreach : Bool
  legalRequirement : Bool
  harmOrLiability : Bool
  deriving DecidableEq, Repr

def listedGround (g : Grounds) : Bool :=
  g.materialOrRepeatedBreach || g.legalRequirement || g.harmOrLiability

-- This models only listed grounds, not all possible rights reserved elsewhere.
theorem noListedGround : listedGround ⟨false, false, false⟩ = false := by decide
example : listedGround ⟨false, true, false⟩ = true := by decide

end Lexguard.Google.Enforcement20260730
