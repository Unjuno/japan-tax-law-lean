import JapanTaxLaw.LocalTax324TenMillionStrict

/-
# LocalTax324TenMillionStrictSpec — independent spec for 地方税法 Num 324/2

Needle 「は、同項の規定にかかわらず、千万円を超える額でそ」.
The implementation uses `10_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `10_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax324TenMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 10_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax324TenMillionStrict
