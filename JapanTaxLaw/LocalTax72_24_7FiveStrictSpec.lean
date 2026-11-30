import JapanTaxLaw.LocalTax72_24_7FiveStrict

/-
# LocalTax72_24_7FiveStrictSpec — independent spec for 地方税法 Num 72_24_7(9)

Needle 「五項までに規定する標準税率を超える税率で事業税」.
The implementation uses `5 < amount`; this independent spec states the
statutory STRICT boundary as `5 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax72_24_7FiveStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 5 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax72_24_7FiveStrict
