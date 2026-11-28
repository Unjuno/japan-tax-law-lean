import JapanTaxLaw.LocalTax278ThreeMillionStrict

/-
# LocalTax278ThreeMillionStrictSpec — independent spec for 地方税法 Num 278/4

Needle 「算した金額を控除した税額）が三百万円を超えるときは」.
The implementation uses `3_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `3_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax278ThreeMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 3_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax278ThreeMillionStrict
