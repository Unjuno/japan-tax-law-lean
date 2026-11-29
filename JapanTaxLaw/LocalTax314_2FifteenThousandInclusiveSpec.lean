import JapanTaxLaw.LocalTax314_2FifteenThousandInclusive

/-
# LocalTax314_2FifteenThousandInclusiveSpec — independent spec for 地方税法 Num 314_2/1

Needle 「命保険料の払込みに充てた場合には、当該剰余金又は割戻金の額（旧生命保険料に係る部分の金額に限る。）を控除した残額。以下（２）及び（３）（ｉｉ）において同じ。）が一万五千円以下である場合」.
The implementation uses `amount <= 15_000`; this independent spec states the
statutory INCLUSIVE boundary as `amount <= 15_000`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「以上」/「以下」/「以内」 are INCLUSIVE: the threshold itself qualifies.
-/
namespace JapanTaxLaw.LocalTax314_2FifteenThousandInclusive

open JapanTaxLaw.TaxFinance

def specInScope (amount : Nat) : Prop := amount <= 15_000

theorem agree_scope (amount : Nat) : inScope amount ↔ specInScope amount := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax314_2FifteenThousandInclusive
