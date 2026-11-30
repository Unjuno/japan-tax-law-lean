import JapanTaxLaw.FracValf1194a6039Spec

namespace JapanTaxLaw.FracValf1194a6039

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 8 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracValf1194a6039
