import JapanTaxLaw.LocalTax278FiveHundredThousandInclusiveAlt4

/-
# LocalTax278FiveHundredThousandInclusiveAlt4Spec — independent spec for 地方税法 Num 278/4

Needle 「した金額とする。一五十万円以下の部分に相当する」.
The implementation uses `amount <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax278FiveHundredThousandInclusiveAlt4

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax278FiveHundredThousandInclusiveAlt4
