import JapanTaxLaw.LocalTax603_2_2ExemptionPeriodOver2YearsStrict

/-
# LocalTax603_2_2ExemptionPeriodOver2YearsStrictSpec — independent spec for 地方税法 Num 603_2_2/1

Needle 「市町村は、土地の所有者等が、その所有する土地を前条第一項の規定に該当する土地（以下本項において「免除土地」という。）として使用し、又は使用させようとする場合において、市町村長が当該事実を認定したところに基づいて定める日から二年を経過する日までの期間（当該認定に係る建物若しくは構築物の建設又は特定施設の整備に要する期間が通常二年を超えることその他その期間を延長することにつきやむを得ない理由があると市町村長が認める場合には、土地の所有者等の申請に基づき五年を超えない範囲内で市町村」.
The implementation uses `2 < years`; this independent spec states the
statutory STRICT boundary as `2 < years`, built from statutory literals only with
no implementation identifier. Universal axiom-free bridge.
「を超える」/「超え」 are STRICT: the threshold itself does NOT qualify.
-/
namespace JapanTaxLaw.LocalTax603_2_2ExemptionPeriodOver2YearsStrict

open JapanTaxLaw.TaxFinance

def specInScope (years : Nat) : Prop := 2 < years

theorem agree_scope (years : Nat) : inScope years ↔ specInScope years := by
  unfold inScope specInScope
  rfl
end JapanTaxLaw.LocalTax603_2_2ExemptionPeriodOver2YearsStrict
