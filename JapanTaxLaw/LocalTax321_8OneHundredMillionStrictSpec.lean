import JapanTaxLaw.LocalTax321_8OneHundredMillionStrict

/-
# LocalTax321_8OneHundredMillionStrictSpec — independent spec for 地方税法 Num 321_8/63

Needle 「）現在における資本金の額又は出資金の額が一億円を超える」.
The implementation uses `100_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `100_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax321_8OneHundredMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 100_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax321_8OneHundredMillionStrict
