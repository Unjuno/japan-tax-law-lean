import JapanTaxLaw.TaxFinance

/-!
# CustomsTariffArt1SubjectMatter — 関税定率法 第一条（目的）REFERENCE

Pinned source:
  Law id: 143AC0000000054
  Revision: 143AC0000000054_20260601_508AC0000000005
  Raw snapshot: data/raw/143AC0000000054_20260601_508AC0000000005.law.json
  sha256: 924a01d3014fd93ea50c6588d5a7ed414becef2ca806918081a18a6ef986ae9c
  Normative unit id: NORM|434331d3b8b6d97e7b0c124830e8e4933e64ef118e5b641db55eee3c0b9d68d1
  Source path: LawBody[1]/MainProvision/MainProvision[0]/Article:1/Article#1/
               Paragraph#1/ParagraphSentence/Sentence#1

原文逐語（pinned）:
  「この法律は、関税の税率、関税を課する場合における課税標準及び関税の減免その他関税制度について定めるものとする。」

This module records the four textual subject anchors named by this sentence:
tariff rates, tax base, relief/reduction, and the open-ended 「その他関税制度」
anchor. The constructors are labels for these anchors, not an exhaustive model
of customs law and not a claim that the topics are mutually exclusive. No rate,
tax-base computation, exemption condition, or legal interpretation is modeled.
Human legal review remains pending.
-/

namespace JapanTaxLaw.CustomsTariffArt1SubjectMatter

/-- Literal subject anchors in 関税定率法 第一条; these are not exhaustive of customs law. -/
inductive SubjectAnchor : Type
  | tariffRate
  | taxBase
  | reliefOrReduction
  | otherCustomsSystem
deriving DecidableEq, Repr

/-- A finite inventory of the four anchors stated in the pinned sentence. -/
def statedAnchors : List SubjectAnchor :=
  [.tariffRate, .taxBase, .reliefOrReduction, .otherCustomsSystem]

/-- The enumerator recognizes exactly the four declared text anchors. -/
def isStatedAnchor (subject : SubjectAnchor) : Bool :=
  subject == .tariffRate || subject == .taxBase ||
    subject == .reliefOrReduction || subject == .otherCustomsSystem

theorem statedAnchors_exact :
    statedAnchors = [.tariffRate, .taxBase, .reliefOrReduction, .otherCustomsSystem] := rfl

theorem anchors_distinct :
    SubjectAnchor.tariffRate ≠ .taxBase ∧
    SubjectAnchor.taxBase ≠ .reliefOrReduction ∧
    SubjectAnchor.reliefOrReduction ≠ .otherCustomsSystem := by decide

theorem every_anchor_is_stated (subject : SubjectAnchor) :
    isStatedAnchor subject = true := by
  cases subject <;> rfl

end JapanTaxLaw.CustomsTariffArt1SubjectMatter
