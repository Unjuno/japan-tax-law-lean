import JapanTaxLaw.LocalTax281FiveHundredThousandStrict

/-
# LocalTax281FiveHundredThousandStrictSpec — independent spec for 地方税法 Num 281/5

Needle 「前項の免れた税額が五十万円を超える」.
The implementation uses `500_000 < amount`; this independent spec states the
statutory STRICT boundary as `500_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax281FiveHundredThousandStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 500_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax281FiveHundredThousandStrict
