import JapanTaxLaw.DecMultd7c505da9aSpec

namespace JapanTaxLaw.DecMultd7c505da9a

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultd7c505da9a
