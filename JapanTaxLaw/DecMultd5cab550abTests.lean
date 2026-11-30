import JapanTaxLaw.DecMultd5cab550abSpec

namespace JapanTaxLaw.DecMultd5cab550ab

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultd5cab550ab
