import JapanTaxLaw.LocalTax15_4TwoInclusive

/-
# LocalTax15_4TwoInclusiveSpec — independent spec for 地方税法 Num 15_4(1)

Needle 「を猶予するものとする。一二以上の道府県又は市町村におい」.
The implementation uses `2 <= amount`; this independent spec states the
statutory INCLUSIVE boundary as `2 <= amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax15_4TwoInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 2 <= amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax15_4TwoInclusive
