import JapanTaxLaw.FracValc71b53b764Spec

namespace JapanTaxLaw.FracValc71b53b764

example : applyFraction 0 = 0 := zero_base
example : applyFraction 5 = 1 := by decide
example : specApply 5 = applyFraction 5 := agree 5

end JapanTaxLaw.FracValc71b53b764
