import JapanTaxLaw.LocalTax701_7OneMillionStrict

/-
# LocalTax701_7OneMillionStrictSpec — independent spec for 地方税法 Num 701_7/2

Needle 「百万円を超える額でその納入しなかつた金」.
The implementation uses `1_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `1_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax701_7OneMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 1_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax701_7OneMillionStrict
