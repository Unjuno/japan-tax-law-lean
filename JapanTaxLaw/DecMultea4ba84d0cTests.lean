import JapanTaxLaw.DecMultea4ba84d0cSpec

namespace JapanTaxLaw.DecMultea4ba84d0c

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultea4ba84d0c
