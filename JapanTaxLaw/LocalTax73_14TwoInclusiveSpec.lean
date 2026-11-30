import JapanTaxLaw.LocalTax73_14TwoInclusive

/-
# LocalTax73_14TwoInclusiveSpec — independent spec for 地方税法 Num 73_14(7)

Needle 「し、又は移転補償金に係る契約をした日から二年以内に、当該収用され、譲渡し、又は移転補償金」.
The implementation uses `amount <= 2`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 2`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax73_14TwoInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 2

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax73_14TwoInclusive
