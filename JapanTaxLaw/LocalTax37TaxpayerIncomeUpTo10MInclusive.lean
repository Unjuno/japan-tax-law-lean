import JapanTaxLaw.TaxFinance

/-
# LocalTax37TaxpayerIncomeUpTo10MInclusive — pinned clause 「（ｉｉ）　当該配偶者の前年の合計所得金額が五十万円以上五十五万円未満である場合　三万円（当該納税義務者の前年の合計所得金額が九百万円を超え九百五十万円以下である場合には二万円、当該納税義務者の前年の合計所得金額が九百五十万円を超え千万円以下である場合には一万円）」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 37, paragraph 1.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|62f3414f7682d8b84c47db16d54b6a74919ed728151516d94fdc947557767756.
原文逐語: 「（ｉｉ）　当該配偶者の前年の合計所得金額が五十万円以上五十五万円未満である場合　三万円（当該納税義務者の前年の合計所得金額が九百万円を超え九百五十万円以下である場合には二万円、当該納税義務者の前年の合計所得金額が九百五十万円を超え千万円以下である場合には一万円）」
Scope: ONLY the 千万円以下 (taxpayer's prior-year total income <= 10000000) INCLUSIVE ceiling of the 一万円 reduced 調整控除 branch for 老人控除対象配偶者 in 地方税法 art. 37(1) item (6)(ii). The 五十万円以上五十五万円未満 spouse-income condition, the 九百万円を超え九百五十万円以下 and 九百五十万円を超え千万円以下 brackets, the 三万円/二万円/一万円 deduction amounts and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax37TaxpayerIncomeUpTo10MInclusive

open JapanTaxLaw.TaxFinance

/-- 「千万円以下」 — statutory threshold literal 10_000_000; INCLUSIVE boundary. -/
def inScope (income : Nat) : Prop := income <= 10_000_000

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (income : Nat) : Bool := decide (income <= 10_000_000)

end JapanTaxLaw.LocalTax37TaxpayerIncomeUpTo10MInclusive
