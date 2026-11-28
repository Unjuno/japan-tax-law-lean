import JapanTaxLaw.LocalTax701_56FiveYearsInclusive

/-
# LocalTax701_56FiveYearsInclusiveSpec — independent spec for 地方税法 Num 701_56/1

Needle 「その違反行為をした者は、五年以下」.
The implementation uses `years <= 5`; this independent spec states the
statutory INCLUSIVE boundary as `years <= 5`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax701_56FiveYearsInclusive

open JapanTaxLaw.TaxFinance

def specInScope (years : Nat) : Prop := years <= 5

theorem agree_scope (years : Nat) : inScope years ↔ specInScope years := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax701_56FiveYearsInclusive
