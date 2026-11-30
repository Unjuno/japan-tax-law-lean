import JapanTaxLaw.FracVald26f00b957Spec

namespace JapanTaxLaw.FracVald26f00b957

example : applyFraction 0 = 0 := zero_base
example : applyFraction 5 = 1 := by decide
example : specApply 5 = applyFraction 5 := agree 5

end JapanTaxLaw.FracVald26f00b957
