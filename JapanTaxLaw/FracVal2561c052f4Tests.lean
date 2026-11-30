import JapanTaxLaw.FracVal2561c052f4Spec

namespace JapanTaxLaw.FracVal2561c052f4

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 938 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal2561c052f4
