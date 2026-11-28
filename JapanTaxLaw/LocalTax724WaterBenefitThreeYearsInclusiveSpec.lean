import JapanTaxLaw.LocalTax724WaterBenefitThreeYearsInclusive

/-
# LocalTax724WaterBenefitThreeYearsInclusiveSpec — independent spec for 地方税法 Num 724/1

Needle 「水利地益税等の全部又は一部を免れたときは、その違反行為をした者は、三年以下の拘禁刑若し」.
The implementation uses `years <= 3`; this independent spec states the
statutory INCLUSIVE boundary as `years <= 3`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax724WaterBenefitThreeYearsInclusive

open JapanTaxLaw.TaxFinance

def specInScope (years : Nat) : Prop := years <= 3

theorem agree_scope (years : Nat) : inScope years ↔ specInScope years := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax724WaterBenefitThreeYearsInclusive
