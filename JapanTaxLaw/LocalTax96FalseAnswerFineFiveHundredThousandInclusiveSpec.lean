import JapanTaxLaw.LocalTax96FalseAnswerFineFiveHundredThousandInclusive

/-
# LocalTax96FalseAnswerFineFiveHundredThousandInclusiveSpec — independent spec for 地方税法 Num 96/1

Needle 「五十万円以下の罰金に処する。一第九十四条第六項の場合において、国税徴収法第百四十一条の」.
The implementation uses `amount <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax96FalseAnswerFineFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax96FalseAnswerFineFiveHundredThousandInclusive
