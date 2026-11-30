import JapanTaxLaw.FracVal4655380e78Spec

namespace JapanTaxLaw.FracVal4655380e78

example : applyFraction 0 = 0 := zero_base
example : applyFraction 4 = 3 := by decide
example : specApply 4 = applyFraction 4 := agree 4

end JapanTaxLaw.FracVal4655380e78
