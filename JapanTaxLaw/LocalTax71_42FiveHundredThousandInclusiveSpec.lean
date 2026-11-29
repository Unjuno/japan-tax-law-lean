import JapanTaxLaw.LocalTax71_42FiveHundredThousandInclusive

/-
# LocalTax71_42FiveHundredThousandInclusiveSpec — independent spec for 地方税法 Num 71_42/1

Needle 「刑又は五十万円以下の罰金に処す」.
The implementation uses `amount <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax71_42FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax71_42FiveHundredThousandInclusive
