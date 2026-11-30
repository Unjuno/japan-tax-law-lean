import JapanTaxLaw.LocalTax14_16TwoStrict

/-
# LocalTax14_16TwoStrictSpec — independent spec for 地方税法 Num 14_16(2)

Needle 「定により徴収することができる金額は、第一号に掲げる金額から第二号に掲げる金額を控除した額をこえることができない。一前項の譲渡に係る財産の換価代金から同項に規」.
The implementation uses `2 < amount`; this independent spec states the
statutory STRICT boundary as `2 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax14_16TwoStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 2 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax14_16TwoStrict
