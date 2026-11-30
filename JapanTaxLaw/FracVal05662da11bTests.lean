import JapanTaxLaw.FracVal05662da11bSpec

namespace JapanTaxLaw.FracVal05662da11b

example : applyFraction 0 = 0 := zero_base
example : applyFraction 3 = 1 := by decide
example : specApply 3 = applyFraction 3 := agree 3

end JapanTaxLaw.FracVal05662da11b
