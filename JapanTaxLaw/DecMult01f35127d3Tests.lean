import JapanTaxLaw.DecMult01f35127d3Spec

namespace JapanTaxLaw.DecMult01f35127d3

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 7 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult01f35127d3
