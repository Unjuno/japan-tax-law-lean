import JapanTaxLaw.LocalTax144_22ExciseTenYearsInclusive

/-
# LocalTax144_22ExciseTenYearsInclusiveSpec — independent spec for 地方税法 Num 144_22/1

Needle 「免税証の交付を受け、免税軽油の引取りを行つたときは、その違反行為をした者は、十年以下の拘禁刑若し」.
The implementation uses `years <= 10`; this independent spec states the
statutory INCLUSIVE boundary as `years <= 10`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax144_22ExciseTenYearsInclusive

open JapanTaxLaw.TaxFinance

def specInScope (years : Nat) : Prop := years <= 10

theorem agree_scope (years : Nat) : inScope years ↔ specInScope years := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax144_22ExciseTenYearsInclusive
