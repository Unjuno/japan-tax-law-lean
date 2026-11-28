import JapanTaxLaw.LocalTax314_6IncomeAtMost10MInclusive

/-
# LocalTax314_6IncomeAtMost10MInclusiveSpec — independent spec for 地方税法 Num 314_6/1

Needle 「（ｉ）　（ｉｉ）に掲げる場合以外の場合　五万円（当該納税義務者の前年の合計所得金額が九百万円を超え九百五十万円以下である場合には四万円、当該納税義務者の前年の合計所得金額が九百五十万円を超え千万円以下である場合には二万円）」.
The implementation uses `income <= 10_000_000`; this independent spec states the
statutory INCLUSIVE boundary as `income <= 10_000_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax314_6IncomeAtMost10MInclusive

open JapanTaxLaw.TaxFinance

def specInScope (income : Nat) : Prop := income <= 10_000_000

theorem agree_scope (income : Nat) : inScope income ↔ specInScope income := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_6IncomeAtMost10MInclusive
