import JapanTaxLaw.LocalTax733_25TwoInclusive

/-
# LocalTax733_25TwoInclusiveSpec — independent spec for 地方税法 Num 733_25/3

Needle 「した者は、二年以下の拘」.
The implementation uses `years <= 2`; this independent spec states the
statutory INCLUSIVE boundary as `years <= 2`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax733_25TwoInclusive

open JapanTaxLaw.TaxFinance

def specInScope (years : Nat) : Prop := years <= 2

theorem agree_scope (years : Nat) : inScope years ↔ specInScope years := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax733_25TwoInclusive
