import JapanTaxLaw.LocalTax724FiveHundredThousandStrict

/-
# LocalTax724FiveHundredThousandStrictSpec — independent spec for 地方税法 Num 724/5

Needle 「万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、五十万円を超える額でその免れた税額に」.
The implementation uses `500_000 < amount`; this independent spec states the
statutory STRICT boundary as `500_000 < amount`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax724FiveHundredThousandStrict

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := 500_000 < amount

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax724FiveHundredThousandStrict
