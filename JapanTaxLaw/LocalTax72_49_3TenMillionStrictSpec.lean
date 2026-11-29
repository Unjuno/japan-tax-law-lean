import JapanTaxLaw.LocalTax72_49_3TenMillionStrict

/-
# LocalTax72_49_3TenMillionStrictSpec — independent spec for 地方税法 Num 72_49_3/2

Needle 「千万円を超える額でその免れた税額に相当する額以下の額とすることができる。」.
The implementation uses `10_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `10_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax72_49_3TenMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 10_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax72_49_3TenMillionStrict
