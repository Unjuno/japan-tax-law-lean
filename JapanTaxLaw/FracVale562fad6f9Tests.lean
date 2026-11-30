import JapanTaxLaw.FracVale562fad6f9Spec

namespace JapanTaxLaw.FracVale562fad6f9

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 70 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVale562fad6f9
