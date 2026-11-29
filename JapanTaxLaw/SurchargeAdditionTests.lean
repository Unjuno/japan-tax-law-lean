import JapanTaxLaw.SurchargeAdditionSpec

/-! Regression tests — iterated-successor spec, commutativity, monotonicity. -/

namespace JapanTaxLaw.SurchargeAddition

example : addSurcharge 100 40 = specAdd 100 40 := addSurcharge_agrees 100 40
example : addSurcharge 100 40 = addSurcharge 40 100 := addSurcharge_comm 100 40
example : addSurcharge 100 0 = 100 := addSurcharge_zero 100
example : addSurcharge 100 40 ≤ addSurcharge 200 40 := addSurcharge_mono 100 200 40 (by decide)

end JapanTaxLaw.SurchargeAddition
