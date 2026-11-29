import JapanTaxLaw.LocalTax295OneMillionThreeHundredFiftyThousandStrict

/-
# LocalTax295OneMillionThreeHundredFiftyThousandStrictSpec — independent spec for 地方税法 Num 295/1

Needle 「額が百三十五万円を超える場合を除く。）」.
The implementation uses `1_350_000 < amount`; this independent spec states the
statutory STRICT boundary as `1_350_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax295OneMillionThreeHundredFiftyThousandStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 1_350_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax295OneMillionThreeHundredFiftyThousandStrict
