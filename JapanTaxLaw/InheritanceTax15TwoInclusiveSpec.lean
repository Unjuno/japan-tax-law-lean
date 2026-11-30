import JapanTaxLaw.InheritanceTax15TwoInclusive

/-
# InheritanceTax15TwoInclusiveSpec — independent spec for 相続税法 Num 15(2)

Needle 「養子の数が二人以上である場合二人」.
The implementation uses `2 <= amount`; this independent spec states the
statutory INCLUSIVE boundary as `2 <= amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.InheritanceTax15TwoInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 2 <= amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.InheritanceTax15TwoInclusive
