import JapanTaxLaw.LocalTax724OneMillionStrict

/-
# LocalTax724OneMillionStrictSpec — independent spec for 地方税法 Num 724/3

Needle 「第一項の免れた税額又は前項の納入しなかつた金額が百万円を超える場合には」.
The implementation uses `1_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `1_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax724OneMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 1_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax724OneMillionStrict
