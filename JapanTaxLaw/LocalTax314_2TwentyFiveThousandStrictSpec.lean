import JapanTaxLaw.LocalTax314_2TwentyFiveThousandStrict

/-
# LocalTax314_2TwentyFiveThousandStrictSpec — independent spec for 地方税法 Num 314_2/1

Needle 「額が二万五千円を超える場合には、二万五千円）」.
The implementation uses `25_000 < amount`; this independent spec states the
statutory STRICT boundary as `25_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax314_2TwentyFiveThousandStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 25_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_2TwentyFiveThousandStrict
