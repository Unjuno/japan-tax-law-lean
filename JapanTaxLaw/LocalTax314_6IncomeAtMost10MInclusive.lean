import JapanTaxLaw.TaxFinance

/-
# LocalTax314_6IncomeAtMost10MInclusive — pinned clause 「（ｉ）　（ｉｉ）に掲げる場合以外の場合　五万円（当該納税義務者の前年の合計所得金額が九百万円を超え九百五十万円以下である場合には四万円、当該納税義務者の前年の合計所得金額が九百五十万円を超え千万円以下である場合には二万円）」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_6, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|94676635121cae0da3ae70e8b94af62bd3b1cce82c1e7bd5727d5f8520005b77.
原文逐語: 「（ｉ）　（ｉｉ）に掲げる場合以外の場合　五万円（当該納税義務者の前年の合計所得金額が九百万円を超え九百五十万円以下である場合には四万円、当該納税義務者の前年の合計所得金額が九百五十万円を超え千万円以下である場合には二万円）」
Scope: ONLY the 千万円以下 (prior-year total income at most 10,000,000 yen) INCLUSIVE bracket ceiling in 地方税法 art. 314_6(1) item （ｉ） for the 二万円 均等割額. The 九百万円を超え九百五十万円以下 bracket, the 五万円 base amount, the 四万円 bracket and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_6IncomeAtMost10MInclusive

open JapanTaxLaw.TaxFinance

/-- 「千万円以下」 — statutory threshold literal 10_000_000; INCLUSIVE boundary. -/
def inScope (income : Nat) : Prop := income <= 10_000_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (income : Nat) : Bool := decide (income <= 10_000_000)

end JapanTaxLaw.LocalTax314_6IncomeAtMost10MInclusive
