import JapanTaxLaw.LocalTax71_37TwoMillionStrict

/-
# LocalTax71_37TwoMillionStrictSpec — independent spec for 地方税法 Num 71_37/2

Needle 「かつた金額が二百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、二百万円を超える額でその納入しなかつた金額に相」.
The implementation uses `2_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `2_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax71_37TwoMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 2_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax71_37TwoMillionStrict
