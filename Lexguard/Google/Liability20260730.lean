import Lexguard.Google.Terms20260730
import Lexguard.California.CLRA

namespace Lexguard.Google.Liability20260730
open Terms20260730

def warranty : ClauseRef :=
  source "provisional-warranty-disclaimer" "In case of problems or disagreements / Warranty disclaimer"

def liability : ClauseRef :=
  source "provisional-liability-all-users" "In case of problems or disagreements / Liabilities / For all users"

def business : ClauseRef :=
  source "provisional-business-indemnity" "In case of problems or disagreements / Liabilities / For business users and organizations only"

def norms : List ContractNorm :=
  [ { source := warranty, kind := .effect, actor := "Google", action := "Disclaim express and implied warranties", exceptions := ["Applicable law", "Express service-specific terms"] }
  , { source := liability, kind := .effect, actor := "Google", action := "Restrict responsibility to breaches of applicable contractual terms", exceptions := ["Applicable law", "Gross negligence", "Willful misconduct"] }
  , { source := liability, kind := .effect, actor := "Google", action := "Exclude specified economic, consequential and punitive losses", exceptions := ["Applicable law", "Gross negligence", "Willful misconduct"] }
  , { source := liability, kind := .effect, actor := "Google", action := "Cap aggregate liability at greater of USD 200 or relevant service fees in preceding 12 months", exceptions := ["Applicable law", "Gross negligence", "Willful misconduct"] }
  , { source := business, kind := .duty, actor := "Business user or organization", action := "Indemnify Google and its directors, officers, employees and contractors for covered third-party proceedings, including government actions, and resulting liability or expense from unlawful service use or breach of general or additional terms", exceptions := ["Applicable law", "Legal exemptions"], conditions := ["Business user or organization"] } ]

-- Cents avoid rounding or floating point assumptions.
def nominalCap (feesCents : Nat) : Nat := max 20000 feesCents

inductive Fact where
  | yes | no | unknown
  deriving DecidableEq, Repr

inductive CapResult where
  | nominal (cents : Nat)
  | exception
  | unresolved
  deriving DecidableEq, Repr

-- A nominal contractual cap is not a determination of enforceability.
def cap (feesCents : Nat) (grossNegligence willfulMisconduct lawPermits : Fact) : CapResult :=
  match grossNegligence, willfulMisconduct, lawPermits with
  | .yes, _, _ | _, .yes, _ | _, _, .no => .exception
  | .no, .no, .yes => .nominal (nominalCap feesCents)
  | _, _, _ => .unresolved

theorem grossNegligenceExcluded (fees : Nat) (w l : Fact) :
    cap fees .yes w l = .exception := by rfl

theorem mandatoryLawOverrides (fees : Nat) (g w : Fact) :
    cap fees g w .no = .exception := by cases g <;> cases w <;> rfl

example : cap 0 .no .no .yes = .nominal 20000 := by decide
example : cap 35000 .no .no .yes = .nominal 35000 := by decide
example : cap 35000 .no .no .unknown = .unresolved := by decide
example : cap 35000 .unknown .no .yes = .unresolved := by decide

end Lexguard.Google.Liability20260730
