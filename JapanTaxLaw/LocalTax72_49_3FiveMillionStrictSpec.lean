import JapanTaxLaw.LocalTax72_49_3FiveMillionStrict

/-
# LocalTax72_49_3FiveMillionStrictSpec — independent spec for 地方税法 Num 72_49_3/4

Needle 「額が五百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、」.
The implementation uses `5_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `5_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax72_49_3FiveMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 5_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax72_49_3FiveMillionStrict
