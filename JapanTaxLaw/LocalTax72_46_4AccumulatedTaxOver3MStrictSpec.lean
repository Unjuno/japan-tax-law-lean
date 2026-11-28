import JapanTaxLaw.LocalTax72_46_4AccumulatedTaxOver3MStrict

/-
# LocalTax72_46_4AccumulatedTaxOver3MStrictSpec — independent spec for 地方税法 Num 72_46/4

Needle 「税額）が三百万円を超えるときは、同項に規定する不申告加算金額は」.
The implementation uses `3_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `3_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax72_46_4AccumulatedTaxOver3MStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 3_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax72_46_4AccumulatedTaxOver3MStrict
