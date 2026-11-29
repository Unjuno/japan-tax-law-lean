import JapanTaxLaw.LocalTax72_39_2OneMillionInclusive

/-
# LocalTax72_39_2OneMillionInclusiveSpec — independent spec for 地方税法 Num 72_39_2/2

Needle 「百万円以下である場合、その猶予の期」.
The implementation uses `amount <= 1_000_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 1_000_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax72_39_2OneMillionInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 1_000_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax72_39_2OneMillionInclusive
