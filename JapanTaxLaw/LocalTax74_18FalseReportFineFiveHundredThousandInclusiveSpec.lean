import JapanTaxLaw.LocalTax74_18FalseReportFineFiveHundredThousandInclusive

/-
# LocalTax74_18FalseReportFineFiveHundredThousandInclusiveSpec — independent spec for 地方税法 Num 74_18/1

Needle 「五十万円以下の罰金に処する。一第七十四条の十六の規定による報告をせず、又は偽つたとき。二前条の規定に違反して、帳簿を備えず、若しくは帳簿の記載をせず、若しくは偽り、又」.
The implementation uses `amount <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax74_18FalseReportFineFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax74_18FalseReportFineFiveHundredThousandInclusive
