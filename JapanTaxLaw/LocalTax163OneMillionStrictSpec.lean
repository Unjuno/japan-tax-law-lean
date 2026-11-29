import JapanTaxLaw.LocalTax163OneMillionStrict

/-
# LocalTax163OneMillionStrictSpec — independent spec for 地方税法 Num 163/2

Needle 「免れた税額が百万円を超える場合には、情状により、同項の罰金の額は、同項の規」.
The implementation uses `1_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `1_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax163OneMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 1_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax163OneMillionStrict
