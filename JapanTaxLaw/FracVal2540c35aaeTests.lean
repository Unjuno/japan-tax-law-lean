import JapanTaxLaw.FracVal2540c35aaeSpec

namespace JapanTaxLaw.FracVal2540c35aae

example : applyFraction 0 = 0 := zero_base
example : applyFraction 1000 = 892 := by decide
example : specApply 1000 = applyFraction 1000 := agree 1000

end JapanTaxLaw.FracVal2540c35aae
