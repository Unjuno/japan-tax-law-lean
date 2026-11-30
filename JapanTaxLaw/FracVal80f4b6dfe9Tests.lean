import JapanTaxLaw.FracVal80f4b6dfe9Spec

namespace JapanTaxLaw.FracVal80f4b6dfe9

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 15 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal80f4b6dfe9
