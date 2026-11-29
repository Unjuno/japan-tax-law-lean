import JapanTaxLaw.LocalTax701_66ThreeInclusive

/-
# LocalTax701_66ThreeInclusiveSpec — independent spec for 地方税法 Num 701_66/1

Needle 「三年以下の拘禁刑若し」.
The implementation uses `years <= 3`; this independent spec states the
statutory INCLUSIVE boundary as `years <= 3`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax701_66ThreeInclusive

open JapanTaxLaw.TaxFinance

def specInScope (years : Nat) : Prop := years <= 3

theorem agree_scope (years : Nat) : inScope years ↔ specInScope years := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax701_66ThreeInclusive
