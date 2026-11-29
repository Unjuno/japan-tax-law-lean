import JapanTaxLaw.LocalTax144_12FiveHundredThousandInclusive

/-
# LocalTax144_12FiveHundredThousandInclusiveSpec — independent spec for 地方税法 Num 144_12/1

Needle 「年以下の拘禁刑又は五十万円以下」.
The implementation uses `amount <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax144_12FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax144_12FiveHundredThousandInclusive
