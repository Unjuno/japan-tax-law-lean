import JapanTaxLaw.LocalTax72_57_2ThreeMonthsInclusive

/-
# LocalTax72_57_2ThreeMonthsInclusiveSpec — independent spec for 地方税法 Num 72_57_2/2

Needle 「その猶予の期間が三月以内である場合又は担保を徴することができない」.
The implementation uses `months <= 3`; this independent spec states the
statutory INCLUSIVE boundary as `months <= 3`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax72_57_2ThreeMonthsInclusive

open JapanTaxLaw.TaxFinance

def specInScope (months : Nat) : Prop := months <= 3

theorem agree_scope (months : Nat) : inScope months ↔ specInScope months := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax72_57_2ThreeMonthsInclusive
