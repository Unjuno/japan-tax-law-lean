import JapanTaxLaw.TaxFinance

/-!
# InheritanceTreatyPurposeAnchors — 相続税法特例等法 第一条（趣旨）REFERENCE

Pinned source:
  Law id: 329AC0000000194
  Revision: 329AC0000000194_20010106_411AC0000000160
  Raw snapshot: data/raw/329AC0000000194_20010106_411AC0000000160.law.json
  sha256: cd3c81115161fdcf265b6fcad96c06508b3c95552275c41cb38bb879b987b1db
  Normative unit id: NORM|462dc73c83a68ff54507e8997b323eb4e6a09534fa5904f992b155750f60343b
  Source path: LawBody[1]/MainProvision/MainProvision[0]/Article:1/Article#1/
               Paragraph#1/ParagraphSentence/Sentence

The sentence names treaty implementation, special provisions to the
Inheritance Tax Act, and 「その他必要な事項」. This module stores those three
textual anchors only. These anchors are not an exhaustive set of necessary
matters. This module does not model treaty rules or the contents or effects of
the Act's special provisions.
Human legal review remains pending.
-/

namespace JapanTaxLaw.InheritanceTreatyPurposeAnchors

/-- The three textual purpose anchors named in the pinned sentence. -/
inductive PurposeAnchor : Type
  | treatyImplementation
  | inheritanceTaxActSpecialProvisions
  | otherNecessaryMatters
deriving DecidableEq, Repr

/-- A vocabulary inventory only; the open-ended third label is not expanded. -/
def statedPurposeAnchors : List PurposeAnchor :=
  [.treatyImplementation, .inheritanceTaxActSpecialProvisions, .otherNecessaryMatters]

/-- Classifies the declared vocabulary labels, not substantive legal coverage. -/
def isStatedPurposeAnchor (anchor : PurposeAnchor) : Bool :=
  anchor == .treatyImplementation || anchor == .inheritanceTaxActSpecialProvisions ||
    anchor == .otherNecessaryMatters

theorem every_purpose_anchor_is_stated (anchor : PurposeAnchor) :
    isStatedPurposeAnchor anchor = true := by
  cases anchor <;> rfl

end JapanTaxLaw.InheritanceTreatyPurposeAnchors
