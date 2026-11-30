import JapanTaxLaw.TaxFinance

/-!
# InheritanceTaxArt1_3NonNationalException — 相続税法 art.1の3(1)(2) (非日本国籍・例外)

Pinned source:
  Law id: 325AC0000000073
  Revision: 325AC0000000073_20260401_506AC0000000008
  Enforcement: 2026-04-01

Normative unit: NORM|875db4b3ee244ec39c6d1c082f2b31e0dd89d754e909fbb6bc89cdb596f5e2ca
Source path: LawBody[3]/MainProvision/MainProvision[0]/Article:1_3/Article#1_3/Paragraph#1/Item#2/Subitem1#2/Subitem1Sentence/Sentence#1
Verbatim unit: 「日本国籍を有しない個人（当該相続又は遺贈に係る被相続人が外国人被相続人又は非居住被相続人である場合を除く。）」

Reading (verbatim): a person without Japanese nationality, except when the
decedent (for the inheritance or gift) is a foreign decedent or a
non-resident decedent. Both flags are caller-established Bools.

Scope: only this exception predicate. The definition of the person, the other
subitems, the tax consequences and all other paragraphs are NOT MODELLED.
One computable slice, not an article- or law-level completion claim.
-/

namespace JapanTaxLaw.InheritanceTaxArt1_3NonNationalException

/-- Whether the person has Japanese nationality. -/
def hasJapaneseNationality : Bool := true
/-- Whether the decedent is a foreign or non-resident decedent. -/
def decedentForeignOrNonResident : Bool := true

/-- The exception applies to a non-national unless the decedent is foreign/non-resident. -/
def inException (nationality : Bool) (decedentForeign : Bool) : Bool :=
  !nationality && !decedentForeign

example : hasJapaneseNationality = true := by decide
example : decedentForeignOrNonResident = true := by decide
example : inException true true = false := by decide
example : inException true false = false := by decide
example : inException false true = false := by decide
example : inException false false = true := by decide

end JapanTaxLaw.InheritanceTaxArt1_3NonNationalException
