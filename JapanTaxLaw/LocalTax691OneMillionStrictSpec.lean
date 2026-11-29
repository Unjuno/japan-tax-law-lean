import JapanTaxLaw.LocalTax691OneMillionStrict

/-
# LocalTax691OneMillionStrictSpec — independent spec for 地方税法 Num 691/3

Needle 「百万円を超える場合には、情状により、当該各項の罰金の額は、当該各項の規定にかかわらず、百万円を超える額でその免れた税額又は納入しなかつた金額に相当する額以下の額とするこ」.
The implementation uses `1_000_000 < amount`; this independent spec states the
statutory STRICT boundary as `1_000_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax691OneMillionStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 1_000_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax691OneMillionStrict
