import JapanTaxLaw.LocalTax154ThreeStrict

/-
# LocalTax154ThreeStrictSpec — independent spec for 地方税法 Num 154/1

Needle 「総排気量が三リットルを超え」.
The implementation uses `3 < amount`; this independent spec states the
statutory STRICT boundary as `3 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax154ThreeStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 3 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax154ThreeStrict
