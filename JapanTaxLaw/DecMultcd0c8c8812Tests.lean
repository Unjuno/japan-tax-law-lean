import JapanTaxLaw.DecMultcd0c8c8812Spec

namespace JapanTaxLaw.DecMultcd0c8c8812

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 21 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultcd0c8c8812
