import JapanTaxLaw.LocalTax314_2NineMillionInclusive

/-
# LocalTax314_2NineMillionInclusiveSpec — independent spec for 地方税法 Num 314_2/1

Needle 「計所得金額が九百万円以下である場合」.
The implementation uses `income <= 9_000_000`; this independent spec states the
statutory INCLUSIVE boundary as `income <= 9_000_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax314_2NineMillionInclusive

open JapanTaxLaw.TaxFinance

def specInScope (income : Nat) : Prop := income <= 9_000_000

theorem agree_scope (income : Nat) : inScope income ↔ specInScope income := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_2NineMillionInclusive
