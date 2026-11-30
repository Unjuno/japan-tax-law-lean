import JapanTaxLaw.TaxFinance

/-!
# CustomsReducedGoodsExportWithinTwoYears — 関税定率法 art.18(3)（輸入許可の日から二年以内に輸出されない場合）

Pinned source:
  Law id: 143AC0000000054
  Revision: 143AC0000000054_20260601_508AC0000000005
  Snapshot: data/raw/143AC0000000054_20260601_508AC0000000005.law.json
  SHA-256: 924a01d3014fd93ea50c6588d5a7ed414becef2ca806918081a18a6ef986ae9c
  Source path: LawBody[1]/MainProvision/MainProvision[31]/Article:18/Article#18/Paragraph#3/ParagraphSentence/Sentence#1

Normative unit: NORM|463d855217ba10ebb8176a3ee6b99caea8e9f218d1b4507acdecb27201dbd2b0
原文逐語: 「第一項の規定により関税の軽減を受けた貨物がその輸入の許可の日から二年以内に輸出されないこととなつた場合においては、同項の規定により軽減を受けた関税を、直ちに徴収する。」

Computation: `limitYears : Nat := 2`; `exportedWithinLimit years := years <= limitYears`.
「二年以内」 is INCLUSIVE: exactly 2 years is still within the window, so the
徴収 trigger (the negation) fires only for years > 2. `years` is a
caller-established natural number of elapsed years (unit: years).

Scope: ONLY the inclusive ≤2-year export window and its complement. The
軽減の要件, the 輸入許可の日, the 関税額 itself, the 徴収手続, the other
paragraphs of art.18, the 担保 rules and every other law are NOT MODELLED.
One bounded computable slice, not an article- or law-level completion claim.
No legal conclusion is provided: LEGAL_REVIEW_PENDING.
No `sorry`, `admit`, `axiom`, no `Classical.choice`.
-/ 
namespace JapanTaxLaw.CustomsReducedGoodsExportWithinTwoYears

open JapanTaxLaw.TaxFinance

/-- art.18(3): 「二年」. Unit: years; domain: Nat. -/
def limitYears : Nat := 2

/-- Inclusive test: 二年以内に輸出された (true at exactly 2). -/
def exportedWithinLimit (years : Nat) : Bool :=
  years <= limitYears

/-- Complement: 輸出されなかつた場合 (the 徴収 trigger of this clause). -/
def collectionTriggered (years : Nat) : Bool :=
  !exportedWithinLimit years

example : limitYears = 2 := by decide
example : exportedWithinLimit 0 = true := by decide
example : exportedWithinLimit 1 = true := by decide
example : exportedWithinLimit 2 = true := by decide
example : exportedWithinLimit 3 = false := by decide

end JapanTaxLaw.CustomsReducedGoodsExportWithinTwoYears
