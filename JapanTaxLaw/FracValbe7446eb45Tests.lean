import JapanTaxLaw.FracValbe7446eb45Spec

namespace JapanTaxLaw.FracValbe7446eb45

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 5 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracValbe7446eb45
