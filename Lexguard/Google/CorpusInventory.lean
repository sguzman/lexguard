import Lexguard.Google.Terms20260730
import Lexguard.Google.Liability20260730
import Lexguard.Google.Content20260730
import Lexguard.Google.Enforcement20260730
import Lexguard.Google.CaliforniaDisclosures

import Lexguard.Google.Play20261117
import Lexguard.Google.YouTube20231215
import Lexguard.Google.YouTubePaid20260211

namespace Lexguard.Google.CorpusInventory

def grouped : List ClauseEntry :=
  Terms20260730.provisionalCorpus ++ Content20260730.corpus ++
    Enforcement20260730.corpus ++ Privacy20261130.corpus ++ CaliforniaDisclosures.corpus

def normCount : Nat :=
  (grouped.map (fun e => e.norms.length)).foldl (· + ·) 0 + Liability20260730.norms.length

def groupCount : Nat := grouped.length + 3

example : groupCount = 37 := by decide
example : normCount = 55 := by decide

def products : List ClauseEntry :=
  Play20261117.corpus ++ YouTube20231215.corpus ++ YouTubePaid20260211.corpus

def totalGroups : Nat := groupCount + products.length
def totalNorms : Nat :=
  normCount + (products.map (fun e => e.norms.length)).foldl (· + ·) 0

example : totalGroups = 101 := by decide
example : totalNorms = 119 := by decide

end Lexguard.Google.CorpusInventory
