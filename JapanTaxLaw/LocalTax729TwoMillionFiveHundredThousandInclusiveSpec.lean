import JapanTaxLaw.LocalTax729TwoMillionFiveHundredThousandInclusive

/-
# LocalTax729TwoMillionFiveHundredThousandInclusiveSpec — independent spec for 地方税法 Num 729/1

Needle 「禁刑若しくは二百五十万円以下の罰金」.
The implementation uses `amount <= 2_500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 2_500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax729TwoMillionFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 2_500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax729TwoMillionFiveHundredThousandInclusive
