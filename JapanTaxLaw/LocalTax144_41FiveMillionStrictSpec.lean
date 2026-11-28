import JapanTaxLaw.LocalTax144_41FiveMillionStrict

/-
# LocalTax144_41FiveMillionStrictSpec — independent spec for 地方税法 Num 144_41/6

Needle 「情状により、同項の罰金の額は、同項の規定にかかわらず、五百万円を超える」.
The implementation uses `5_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `5_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax144_41FiveMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 5_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax144_41FiveMillionStrict
