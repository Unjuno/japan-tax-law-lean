import JapanTaxLaw.FracValb59a1d5672Spec

namespace JapanTaxLaw.FracValb59a1d5672

example : applyFraction 0 = 0 := zero_base
example : applyFraction 17 = 10 := by decide
example : specApply 17 = applyFraction 17 := agree 17

end JapanTaxLaw.FracValb59a1d5672
