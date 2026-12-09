namespace Lexguard

/-- Contract source namespace; not a statutory location. -/
structure ClauseRef where
  documentId : String
  versionId : String
  clauseId : String
  sourceUrl : String
  /-- Absent until raw capture and text alignment have been verified. -/
  contentSha256 : Option String := none
  locator : String := ""
  deriving Repr, DecidableEq

/-- Shared vocabulary with upstream UsLaw.NKind, with assertions kept distinct. -/
inductive NormKind where
  | duty | prohibition | permission | power | right | exemption | definition
  | penalty | effect | establishment | appropriation | procedure | purpose
  | representation | other
  deriving Repr, DecidableEq

inductive CoverageStatus where
  | operative | nonNormative | unresolved | unreviewed
  deriving Repr, DecidableEq

/-- Text-level interpretation; not a proof of applicability or enforceability. -/
structure ContractNorm where
  source : ClauseRef
  kind : NormKind
  actor : String
  action : String
  conditions : List String := []
  exceptions : List String := []
  temporalScope : Option String := none
  jurisdictionScope : Option String := none
  deriving Repr

structure ClauseEntry where
  source : ClauseRef
  status : CoverageStatus
  norms : List ContractNorm := []
  deriving Repr

end Lexguard
