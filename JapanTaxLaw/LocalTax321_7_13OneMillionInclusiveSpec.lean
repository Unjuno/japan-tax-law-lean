import JapanTaxLaw.LocalTax321_7_13OneMillionInclusive

/-
# LocalTax321_7_13OneMillionInclusiveSpec — independent spec for 地方税法 Num 321_7_13/2

Needle 「その猶予に係る税額が百万円以下」.
The implementation uses `amount <= 1_000_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 1_000_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax321_7_13OneMillionInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 1_000_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax321_7_13OneMillionInclusive
