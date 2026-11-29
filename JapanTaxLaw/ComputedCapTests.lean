import JapanTaxLaw.ComputedCapSpec

/-! Regression tests — computed-limit cap, independent spec, bounds. -/

namespace JapanTaxLaw.ComputedCap

example : computedCap 1500 10 100 = 1000 := by decide
example : computedCap 1500 10 100 = specComputedCap 1500 10 100 :=
  computedCap_agrees 1500 10 100
example : computedCap 800 10 100 = specComputedCap 800 10 100 :=
  computedCap_agrees 800 10 100
example : computedCap 1500 10 100 ≤ 10 * 100 := computedCap_le_limit 1500 10 100
example : computedCap 800 10 100 ≤ 800 := computedCap_le_amount 800 10 100

end JapanTaxLaw.ComputedCap
