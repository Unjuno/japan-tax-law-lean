import JapanTaxLaw.LocalTax144_47ThreeMillionYenStrict

/-
# LocalTax144_47ThreeMillionYenStrictSpec — independent spec for 地方税法 Num 144_47/4

Needle 「その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超える」.
The implementation uses `3_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `3_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax144_47ThreeMillionYenStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 3_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax144_47ThreeMillionYenStrict
