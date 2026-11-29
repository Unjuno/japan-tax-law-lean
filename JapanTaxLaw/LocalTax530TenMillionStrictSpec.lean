import JapanTaxLaw.LocalTax530TenMillionStrict

/-
# LocalTax530TenMillionStrictSpec — independent spec for 地方税法 Num 530/2

Needle 「千万円を超える場合には、情状により、同項の」.
The implementation uses `10_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `10_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax530TenMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 10_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax530TenMillionStrict
