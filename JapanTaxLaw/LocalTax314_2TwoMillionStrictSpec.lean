import JapanTaxLaw.LocalTax314_2TwoMillionStrict

/-
# LocalTax314_2TwoMillionStrictSpec — independent spec for 地方税法 Num 314_2/1

Needle 「その超える金額（その金額が二百万円を超える」.
The implementation uses `2_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `2_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax314_2TwoMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 2_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_2TwoMillionStrict
