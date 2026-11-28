import JapanTaxLaw.LocalTax603_2_2ExemptionPeriodOver2YearsStrictSpec

/- Kernel-decided boundary checks for 「市町村は、土地の所有者等が、その所有する土地を前条第一項の規定に該当する土地（以下本項において「免除土地」という。）として使用し、又は使用させようとする場合において、市町村長が当該事実を認定したところに基づいて定める日から二年を経過する日までの期間（当該認定に係る建物若しくは構築物の建設又は特定施設の整備に要する期間が通常二年を超えることその他その期間を延長することにつきやむを得ない理由があると市町村長が認める場合には、土地の所有者等の申請に基づき五年を超えない範囲内で市町村」. -/
namespace JapanTaxLaw.LocalTax603_2_2ExemptionPeriodOver2YearsStrict

open JapanTaxLaw.TaxFinance

example : inScopeBool 0 = false := by decide  -- zero
example : inScopeBool 1 = false := by decide  -- small_input
example : inScopeBool 1 = false := by decide  -- threshold_below
example : inScopeBool 2 = false := by decide  -- threshold_at (exclusive)
example : inScopeBool 3 = true := by decide  -- threshold_above
example : ¬ inScope 0 := by unfold inScope; decide  -- zero (Prop)
example : ¬ inScope 2 := by unfold inScope; decide  -- threshold_at (exclusive, Prop)
example : inScope 3 := by unfold inScope; decide  -- outside (Prop, above)
example : inScope 3 ↔ specInScope 3 := agree_scope 3
example (years : Nat) : inScope years ↔ specInScope years := agree_scope years

end JapanTaxLaw.LocalTax603_2_2ExemptionPeriodOver2YearsStrict
