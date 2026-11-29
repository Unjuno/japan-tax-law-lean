import JapanTaxLaw.LocalTax314_2TwentyFourMillionInclusive

/-
# LocalTax314_2TwentyFourMillionInclusiveSpec — independent spec for 地方税法 Num 314_2/2

Needle 「の合計所得金額が二千四百万円以下」.
The implementation uses `amount <= 24_000_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 24_000_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax314_2TwentyFourMillionInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 24_000_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_2TwentyFourMillionInclusive
