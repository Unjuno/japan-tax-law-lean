import JapanTaxLaw.LocalTax324FiveMillionStrict

/-
# LocalTax324FiveMillionStrictSpec — independent spec for 地方税法 Num 324/6

Needle 「らず、五百万円を超える額でその免れ」.
The implementation uses `5_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `5_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax324FiveMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 5_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax324FiveMillionStrict
