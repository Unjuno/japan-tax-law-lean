import JapanTaxLaw.LocalTax72_49_10FalseReportFineFiveHundredThousandInclusive

/-
# LocalTax72_49_10FalseReportFineFiveHundredThousandInclusiveSpec — independent spec for 地方税法 Num 72_49_10/1

Needle 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第七十二条の四十九の五第一項の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二第七十二条の四十九の五第一項の規定に」.
The implementation uses `amount <= 500_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 500_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax72_49_10FalseReportFineFiveHundredThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 500_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax72_49_10FalseReportFineFiveHundredThousandInclusive
