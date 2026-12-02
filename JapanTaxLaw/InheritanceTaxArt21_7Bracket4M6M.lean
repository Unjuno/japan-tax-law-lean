import JapanTaxLaw.TaxFinance

/-!
# InheritanceTaxArt21_7Bracket4M6M — 相続税法 art.21の7 表「四百万円を超え六百万円以下の金額」 bounded L4 モデル

Sources (pinned):
  Law id: 325AC0000000073
  Revision: 325AC0000000073_20260401_506AC0000000008
  Raw snapshot: data/raw/325AC0000000073_20260401_506AC0000000008.law.json
  SHA-256: c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7
  Norm unit NORM|246a67a42516a454e7df2f7fc108debef44b46afd4aef3c1dd5e5f0e08115c11
  Source path: LawBody[3]/MainProvision/MainProvision[1]/Article:21_7/Article#21_7/Paragraph#1/TableStruct/Table/TableRow/TableColumn/Sentence#1

原文逐語（表セル）: 「四百万円を超え六百万円以下の金額」

Computation（原文逐語から導出、帯域スライスのみ、単位: 円）:
  lowerExclusive := 4000000（四百万円を超え）
  upperInclusive := 6000000（六百万円以下）
  inBand amount := amount > 4000000 && amount <= 6000000

Scope / NOT MODELLED:
  - 速算表の税率・控除額・他の帯域・表全体は NOT MODELLED。
  - 本モデルは当該表セルの帯域のみ。条文全体の意味検証を主張しない。
  - 人間による法的レビューは未了（LEGAL_REVIEW_PENDING）。

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.InheritanceTaxArt21_7Bracket4M6M

/-- 下限（四百万円を超え、含まない）。 -/
def lowerExclusive : Nat := 4000000

/-- 上限（六百万円以下、含む）。 -/
def upperInclusive : Nat := 6000000

/-- 四百万円超六百万円以下の帯域か。 -/
def inBand (amount : Nat) : Bool :=
  amount > lowerExclusive && amount <= upperInclusive

example : inBand 0 = false := by decide
example : inBand 4000000 = false := by decide
example : inBand 4000001 = true := by decide
example : inBand 6000000 = true := by decide
example : inBand 6000001 = false := by decide

end JapanTaxLaw.InheritanceTaxArt21_7Bracket4M6M
