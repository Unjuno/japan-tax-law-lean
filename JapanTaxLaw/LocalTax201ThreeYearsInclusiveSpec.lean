import JapanTaxLaw.LocalTax201ThreeYearsInclusive

/-
# LocalTax201ThreeYearsInclusiveSpec — independent spec for 地方税法 Num 201/1

Needle 「たときは、その者は、三年以下」.
The implementation uses `years <= 3`; this independent spec states the
statutory INCLUSIVE boundary as `years <= 3`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax201ThreeYearsInclusive

open JapanTaxLaw.TaxFinance

def specInScope (years : Nat) : Prop := years <= 3

theorem agree_scope (years : Nat) : inScope years ↔ specInScope years := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax201ThreeYearsInclusive
