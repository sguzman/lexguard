import Lexguard.Google.Terms20260730

namespace Lexguard.Google.SourceAlignment

structure Anchor where
  clauseId : String
  blockId : String
  blockSha256 : String
  startByte : Nat
  endByteExclusive : Nat
  deriving Repr, DecidableEq

-- Machine-observed anchor matches, not reviewed interpretation or raw-byte retention.
def textSha256 : String := "433a2de0baa8bd14120ace54991e573669dc3ce9a32b003220940e3b217615d8"
def rawSha256 : String := "fad5f299a002d340b01f16c7c312f4615a2eccebad4cd808c493215bddab4e4b"
def textBytes : Nat := 28162
def captureRun : Nat := 48210856982

def anchors : List Anchor :=
  [{ clauseId := "provisional-service-change-notice", blockId := "block-68-a0852f89d307e13550ca2aca10238ecec6cb1c914aa38f2b6f8f94b4145bf068", blockSha256 := "a0852f89d307e13550ca2aca10238ecec6cb1c914aa38f2b6f8f94b4145bf068", startByte := 4733, endByteExclusive := 5194 }
  ,  { clauseId := "provisional-terms-amendment-notice", blockId := "block-207-83de83114ea05c04ad9a9ce1ab8be10fab686203491031bdadff17ff53673795", blockSha256 := "83de83114ea05c04ad9a9ce1ab8be10fab686203491031bdadff17ff53673795", startByte := 24166, endByteExclusive := 24849 }
  ,  { clauseId := "provisional-governing-law", blockId := "block-198-ef25a1db1e105659b9cc42e679e841863ff75a461f0262db0406c8133623312a", blockSha256 := "ef25a1db1e105659b9cc42e679e841863ff75a461f0262db0406c8133623312a", startByte := 22447, endByteExclusive := 22831 }
  ,  { clauseId := "provisional-nonwaivable-rights", blockId := "block-200-3411d72a3fbf41a70ff9e0eb4b847a3081a95087c84d14dd1c8d9ebcd5f9f571", blockSha256 := "3411d72a3fbf41a70ff9e0eb4b847a3081a95087c84d14dd1c8d9ebcd5f9f571", startByte := 22850, endByteExclusive := 23014 } ]

def Anchor.valid (a : Anchor) : Bool :=
  a.startByte < a.endByteExclusive && a.endByteExclusive <= textBytes &&
  a.blockSha256.length == 64

set_option maxRecDepth 4096 in
example : anchors.all Anchor.valid = true := by decide

set_option maxRecDepth 4096 in
example : anchors.map Anchor.clauseId =
    Terms20260730.provisionalCorpus.map (fun c => c.source.clauseId) := by decide

end Lexguard.Google.SourceAlignment
