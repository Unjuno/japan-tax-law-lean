import JapanTaxLaw.LocalTax675FiveHundredThousandInclusive

/-
# LocalTax675FiveHundredThousandInclusiveSpec — independent spec for 地方税法 Num 675/1

Needle 「は、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒」.
The implementation uses `amount <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax675FiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax675FiveHundredThousandInclusive
