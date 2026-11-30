import JapanTaxLaw.FracVal159de1ad0cSpec

namespace JapanTaxLaw.FracVal159de1ad0c

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 55 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal159de1ad0c
