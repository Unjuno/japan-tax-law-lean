import JapanTaxLaw.DecMultd77f6d53b1Spec

namespace JapanTaxLaw.DecMultd77f6d53b1

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultd77f6d53b1
