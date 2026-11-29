import JapanTaxLaw.LocalTax358OneMillionStrict

/-
# LocalTax358OneMillionStrictSpec — independent spec for 地方税法 Num 358/2

Needle 「百万円を超える額でその免れた税額に相当する」.
The implementation uses `1_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `1_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax358OneMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 1_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax358OneMillionStrict
