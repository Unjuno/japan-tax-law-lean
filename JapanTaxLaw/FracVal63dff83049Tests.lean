import JapanTaxLaw.FracVal63dff83049Spec

namespace JapanTaxLaw.FracVal63dff83049

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 8 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal63dff83049
