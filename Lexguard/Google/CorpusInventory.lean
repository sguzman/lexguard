import Lexguard.Google.Terms20260730
import Lexguard.Google.Liability20260730
import Lexguard.Google.Content20260730
import Lexguard.Google.Enforcement20260730
import Lexguard.Google.CaliforniaDisclosures

import Lexguard.Google.Play20261117
import Lexguard.Google.YouTube20231215
import Lexguard.Google.YouTubePaid20260211

import Lexguard.Google.Chrome20250930
import Lexguard.Google.Drive20251022
import Lexguard.Google.GeminiCalling20260924
import Lexguard.Google.GeminiPrivacy20261116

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
  Play20261117.corpus ++ YouTube20231215.corpus ++ YouTubePaid20260211.corpus ++
    Chrome20250930.corpus ++
    Drive20251022.corpus ++
    GeminiCalling20260924.corpus ++
    GeminiPrivacy20261116.corpus

def totalGroups : Nat := groupCount + products.length
def totalNorms : Nat :=
  normCount + (products.map (fun e => e.norms.length)).foldl (· + ·) 0

set_option maxRecDepth 8192 in
example : totalGroups = 219 := by decide
set_option maxRecDepth 8192 in
example : totalNorms = 237 := by decide

end Lexguard.Google.CorpusInventory
