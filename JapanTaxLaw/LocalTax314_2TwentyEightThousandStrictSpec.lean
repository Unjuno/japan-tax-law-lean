import JapanTaxLaw.LocalTax314_2TwentyEightThousandStrict

/-
# LocalTax314_2TwentyEightThousandStrictSpec — independent spec for 地方税法 Num 314_2/1

Needle 「当該合計額が二万八千円を超える場合に」.
The implementation uses `28_000 < total`; this independent spec states the
statutory STRICT boundary as `28_000 < total`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax314_2TwentyEightThousandStrict

open JapanTaxLaw.TaxFinance

def specInScope (total : Nat) : Prop := 28_000 < total

theorem agree_scope (total : Nat) : inScope total ↔ specInScope total := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_2TwentyEightThousandStrict
