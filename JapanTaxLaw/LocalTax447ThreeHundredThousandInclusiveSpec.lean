import JapanTaxLaw.LocalTax447ThreeHundredThousandInclusive

/-
# LocalTax447ThreeHundredThousandInclusiveSpec — independent spec for 地方税法 Num 447/1

Needle 「違反行為をした者は、三十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の帳簿書類そ」.
The implementation uses `amount <= 300_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 300_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax447ThreeHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 300_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax447ThreeHundredThousandInclusive
