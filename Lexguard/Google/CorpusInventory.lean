import Lexguard.Google.Terms20260730
import Lexguard.Google.Liability20260730
import Lexguard.Google.Content20260730
import Lexguard.Google.Enforcement20260730
import Lexguard.Google.CaliforniaDisclosures

namespace Lexguard.Google.CorpusInventory

def grouped : List ClauseEntry :=
  Terms20260730.provisionalCorpus ++ Content20260730.corpus ++
    Enforcement20260730.corpus ++ Privacy20261130.corpus ++ CaliforniaDisclosures.corpus

def normCount : Nat :=
  (grouped.map (fun e => e.norms.length)).foldl (· + ·) 0 + Liability20260730.norms.length

def groupCount : Nat := grouped.length + 3

example : groupCount = 37 := by decide
example : normCount = 55 := by decide

end Lexguard.Google.CorpusInventory
