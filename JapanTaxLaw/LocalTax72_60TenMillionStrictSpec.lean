import JapanTaxLaw.LocalTax72_60TenMillionStrict

/-
# LocalTax72_60TenMillionStrictSpec — independent spec for 地方税法 Num 72_60/2

Needle 「税額が千万円を超える場合には、情」.
The implementation uses `10_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `10_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax72_60TenMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 10_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax72_60TenMillionStrict
