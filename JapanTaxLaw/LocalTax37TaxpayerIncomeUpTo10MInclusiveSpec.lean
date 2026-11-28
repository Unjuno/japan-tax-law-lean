import JapanTaxLaw.LocalTax37TaxpayerIncomeUpTo10MInclusive

/-
# LocalTax37TaxpayerIncomeUpTo10MInclusiveSpec — independent spec for 地方税法 Num 37/1

Needle 「（ｉｉ）　当該配偶者の前年の合計所得金額が五十万円以上五十五万円未満である場合　三万円（当該納税義務者の前年の合計所得金額が九百万円を超え九百五十万円以下である場合には二万円、当該納税義務者の前年の合計所得金額が九百五十万円を超え千万円以下である場合には一万円）」.
The implementation uses `income <= 10_000_000`; this independent spec states the
statutory INCLUSIVE boundary as `income <= 10_000_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax37TaxpayerIncomeUpTo10MInclusive

open JapanTaxLaw.TaxFinance

def specInScope (income : Nat) : Prop := income <= 10_000_000

theorem agree_scope (income : Nat) : inScope income ↔ specInScope income := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax37TaxpayerIncomeUpTo10MInclusive
