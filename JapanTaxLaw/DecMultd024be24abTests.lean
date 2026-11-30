import JapanTaxLaw.DecMultd024be24abSpec

namespace JapanTaxLaw.DecMultd024be24ab

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultd024be24ab
