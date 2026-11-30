import JapanTaxLaw.FracValbace0a06e9Spec

namespace JapanTaxLaw.FracValbace0a06e9

example : applyFraction 0 = 0 := zero_base
example : applyFraction 22 = 10 := by decide
example : specApply 22 = applyFraction 22 := agree 22

end JapanTaxLaw.FracValbace0a06e9
