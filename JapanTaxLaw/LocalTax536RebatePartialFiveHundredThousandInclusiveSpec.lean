import JapanTaxLaw.LocalTax536RebatePartialFiveHundredThousandInclusive

/-
# LocalTax536RebatePartialFiveHundredThousandInclusiveSpec — independent spec for 地方税法 Num 536/4

Needle 「割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下」.
The implementation uses `amount <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax536RebatePartialFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax536RebatePartialFiveHundredThousandInclusive
