import JapanTaxLaw.LocalTax71_20_3TwoYearsInclusive

/-
# LocalTax71_20_3TwoYearsInclusiveSpec — independent spec for 地方税法 Num 71_20/3

Needle 「相手方としてその違反行為をした者は、二年以下の拘禁刑若し」.
The implementation uses `years <= 2`; this independent spec states the
statutory INCLUSIVE boundary as `years <= 2`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax71_20_3TwoYearsInclusive

open JapanTaxLaw.TaxFinance

def specInScope (years : Nat) : Prop := years <= 2

theorem agree_scope (years : Nat) : inScope years ↔ specInScope years := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax71_20_3TwoYearsInclusive
