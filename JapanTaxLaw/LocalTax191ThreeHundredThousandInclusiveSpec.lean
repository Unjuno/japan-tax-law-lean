import JapanTaxLaw.LocalTax191ThreeHundredThousandInclusive

/-
# LocalTax191ThreeHundredThousandInclusiveSpec — independent spec for 地方税法 Num 191/1

Needle 「をした者は、三十万円以下の罰金」.
The implementation uses `amount <= 300_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 300_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax191ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 300_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax191ThreeHundredThousandInclusive
