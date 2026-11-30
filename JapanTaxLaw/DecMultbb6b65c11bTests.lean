import JapanTaxLaw.DecMultbb6b65c11bSpec

namespace JapanTaxLaw.DecMultbb6b65c11b

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultbb6b65c11b
