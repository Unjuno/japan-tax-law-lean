import JapanTaxLaw.FracValfc57087568Spec

namespace JapanTaxLaw.FracValfc57087568

example : applyFraction 0 = 0 := zero_base
example : applyFraction 3 = 2 := by decide
example : specApply 3 = applyFraction 3 := agree 3

end JapanTaxLaw.FracValfc57087568
