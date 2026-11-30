import JapanTaxLaw.InheritanceTax66_2ThreeInclusive

/-
# InheritanceTax66_2ThreeInclusiveSpec — independent spec for 相続税法 Num 66_2(2)

Needle 「を超える期間の合計が三年以上であること。」.
The implementation uses `3 <= amount`; this independent spec states the
statutory INCLUSIVE boundary as `3 <= amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.InheritanceTax66_2ThreeInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 3 <= amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.InheritanceTax66_2ThreeInclusive
