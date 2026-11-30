import JapanTaxLaw.LocalTax144_37FalseReportFineFiveHundredThousandInclusive

/-
# LocalTax144_37FalseReportFineFiveHundredThousandInclusiveSpec — independent spec for 地方税法 Num 144_37/1

Needle 「一年以下の拘禁刑又は五十万円以下の罰金に処する。一第百四十四条の三十四第一項から第三項までの規定による届出をせず、又は偽つたとき。二第百四十四条の三十五第一項から第三項までの規定による報」.
The implementation uses `amount <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax144_37FalseReportFineFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax144_37FalseReportFineFiveHundredThousandInclusive
