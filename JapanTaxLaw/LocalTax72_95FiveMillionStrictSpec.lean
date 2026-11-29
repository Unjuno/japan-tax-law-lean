import JapanTaxLaw.LocalTax72_95FiveMillionStrict

/-
# LocalTax72_95FiveMillionStrictSpec — independent spec for 地方税法 Num 72_95/5

Needle 「項の罰金の額は、同項の規定にかかわらず、五百万円を超える額でその免れた税額に」.
The implementation uses `5_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `5_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax72_95FiveMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 5_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax72_95FiveMillionStrict
