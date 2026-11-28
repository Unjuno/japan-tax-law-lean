import JapanTaxLaw.LocalTax701_19OneMillionFiveHundredThousandInclusive

/-
# LocalTax701_19OneMillionFiveHundredThousandInclusiveSpec — independent spec for 地方税法 Num 701_19/3

Needle 「以下の拘禁刑若しくは百五十万円以下の罰金に処し」.
The implementation uses `amount <= 1_500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 1_500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax701_19OneMillionFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 1_500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax701_19OneMillionFiveHundredThousandInclusive
