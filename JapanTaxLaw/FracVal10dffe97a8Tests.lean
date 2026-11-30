import JapanTaxLaw.FracVal10dffe97a8Spec

namespace JapanTaxLaw.FracVal10dffe97a8

example : applyFraction 0 = 0 := zero_base
example : applyFraction 10 = 8 := by decide
example : specApply 10 = applyFraction 10 := agree 10

end JapanTaxLaw.FracVal10dffe97a8
