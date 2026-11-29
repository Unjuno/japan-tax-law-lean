import JapanTaxLaw.LocalTax739_6FiveHundredThousandInclusive

/-
# LocalTax739_6FiveHundredThousandInclusiveSpec — independent spec for 地方税法 Num 739_6/4

Needle 「五十万円以下の罰金に処する。一前条第一項又は」.
The implementation uses `amount <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax739_6FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax739_6FiveHundredThousandInclusive
