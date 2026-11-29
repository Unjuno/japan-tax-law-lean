import JapanTaxLaw.LocalTax701_61ThreeMillionInclusive

/-
# LocalTax701_61ThreeMillionInclusiveSpec — independent spec for 地方税法 Num 701_61/4

Needle 「三百万円以下の部分に相当」.
The implementation uses `amount <= 3_000_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 3_000_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax701_61ThreeMillionInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 3_000_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax701_61ThreeMillionInclusive
