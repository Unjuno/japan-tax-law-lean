import JapanTaxLaw.FracVal470f6e030aSpec

namespace JapanTaxLaw.FracVal470f6e030a

example : applyFraction 0 = 0 := zero_base
example : applyFraction 100 = 20 := by decide
example : specApply 100 = applyFraction 100 := agree 100

end JapanTaxLaw.FracVal470f6e030a
