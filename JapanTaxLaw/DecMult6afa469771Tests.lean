import JapanTaxLaw.DecMult6afa469771Spec

namespace JapanTaxLaw.DecMult6afa469771

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult6afa469771
