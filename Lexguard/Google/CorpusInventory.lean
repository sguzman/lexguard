import Lexguard.Google.Terms20260730
import Lexguard.Google.Privacy20261210
import Lexguard.Google.TermsExpansion20260730
import Lexguard.Google.Liability20260730
import Lexguard.Google.Content20260730
import Lexguard.Google.Enforcement20260730
import Lexguard.Google.CaliforniaDisclosures

import Lexguard.Google.Play20261117
import Lexguard.Google.YouTube20231215
import Lexguard.Google.YouTubePaid20260211
import Lexguard.Google.VirtualItemsObserved20261211
import Lexguard.Google.YouTubeHypeRefundObserved20261211

import Lexguard.Google.Chrome20250930
import Lexguard.Google.Drive20251022
import Lexguard.Google.GeminiCalling20260924
import Lexguard.Google.GeminiPrivacy20261116

import Lexguard.Google.Maps20260127
import Lexguard.Google.One20261001
import Lexguard.Google.GmailPolicies20261020
import Lexguard.Google.PhotosPolicies20261209
import Lexguard.Google.StoragePolicy20261209

import Lexguard.Google.AICreditHelp20261209
import Lexguard.Google.AICreditManagement20261209
import Lexguard.Google.AIUse20241217

import Lexguard.Google.SundayTicket20260211
import Lexguard.Google.YouTubeTV20260211
import Lexguard.Google.Primetime20260211
import Lexguard.Google.Premium20260211

namespace Lexguard.Google.CorpusInventory

def grouped : List ClauseEntry :=
  Terms20260730.provisionalCorpus ++ TermsExpansion20260730.corpus ++ Content20260730.corpus ++
    Enforcement20260730.corpus ++ Privacy20261130.corpus ++ CaliforniaDisclosures.corpus ++ Privacy20261210.corpus

def normCount : Nat :=
  (grouped.map (fun e => e.norms.length)).foldl (· + ·) 0 + Liability20260730.norms.length

def groupCount : Nat := grouped.length + 3

set_option maxRecDepth 16384 in
example : groupCount = 231 := by decide
set_option maxRecDepth 16384 in
example : normCount = 249 := by decide

def products : List ClauseEntry :=
  Play20261117.corpus ++ YouTube20231215.corpus ++ YouTubePaid20260211.corpus ++
    Chrome20250930.corpus ++
    Drive20251022.corpus ++
    GeminiCalling20260924.corpus ++
    GeminiPrivacy20261116.corpus ++
    Maps20260127.corpus ++
    One20261001.corpus ++
    GmailPolicies20261020.corpus ++
    PhotosPolicies20261209.corpus ++
    StoragePolicy20261209.corpus ++
    AICreditHelp20261209.corpus ++
    AICreditManagement20261209.corpus ++
    AIUse20241217.corpus ++
    SundayTicket20260211.corpus ++
    YouTubeTV20260211.corpus ++
    Primetime20260211.corpus ++
    Premium20260211.corpus ++ VirtualItemsObserved20261211.corpus ++ YouTubeHypeRefundObserved20261211.corpus

-- Version-inclusive totals, not unique current legal propositions.
def currentPrivacyGroups : Nat := Privacy20261210.corpus.length
def historicalPrivacyGroups : Nat := Privacy20261130.corpus.length + CaliforniaDisclosures.corpus.length
example : currentPrivacyGroups = 112 := by decide
example : historicalPrivacyGroups = 20 := by decide

def totalGroups : Nat := groupCount + products.length
def totalNorms : Nat :=
  normCount + (products.map (fun e => e.norms.length)).foldl (· + ·) 0

set_option maxRecDepth 16384 in
example : totalGroups = 679 := by decide
set_option maxRecDepth 16384 in
example : totalNorms = 697 := by decide

end Lexguard.Google.CorpusInventory
