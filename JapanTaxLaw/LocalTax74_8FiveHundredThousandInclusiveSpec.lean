import JapanTaxLaw.LocalTax74_8FiveHundredThousandInclusive

/-
# LocalTax74_8FiveHundredThousandInclusiveSpec — independent spec for 地方税法 Num 74_8/1

Needle 「五十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の質問に対して答弁をせず、又は偽りの陳述を」.
The implementation uses `amount <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax74_8FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax74_8FiveHundredThousandInclusive
