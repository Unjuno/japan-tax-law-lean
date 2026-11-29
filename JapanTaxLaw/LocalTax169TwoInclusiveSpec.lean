import JapanTaxLaw.LocalTax169TwoInclusive

/-
# LocalTax169TwoInclusiveSpec — independent spec for 地方税法 Num 169/3

Needle 「行為をした者は、二年以下」.
The implementation uses `amount <= 2`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 2`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax169TwoInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 2

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax169TwoInclusive
