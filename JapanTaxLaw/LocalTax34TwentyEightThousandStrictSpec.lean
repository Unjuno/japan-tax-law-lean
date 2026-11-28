import JapanTaxLaw.LocalTax34TwentyEightThousandStrict

/-
# LocalTax34TwentyEightThousandStrictSpec — independent spec for 地方税法 Num 34/1

Needle 「それぞれ次に定める金額の合計額（当該合計額が二万八千円を超える」.
The implementation uses `28_000 < amount`; this independent spec states the
statutory STRICT boundary as `28_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax34TwentyEightThousandStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 28_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax34TwentyEightThousandStrict
