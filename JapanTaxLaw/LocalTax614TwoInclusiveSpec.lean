import JapanTaxLaw.LocalTax614TwoInclusive

/-
# LocalTax614TwoInclusiveSpec — independent spec for 地方税法 Num 614/3

Needle 「となつたときは、その相手方としてその違反行為をした者は、二年以下の拘禁」.
The implementation uses `years <= 2`; this independent spec states the
statutory INCLUSIVE boundary as `years <= 2`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax614TwoInclusive

open JapanTaxLaw.TaxFinance

def specInScope (years : Nat) : Prop := years <= 2

theorem agree_scope (years : Nat) : inScope years ↔ specInScope years := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax614TwoInclusive
