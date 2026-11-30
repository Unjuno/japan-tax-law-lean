import JapanTaxLaw.DecMultd77c1e621cSpec

namespace JapanTaxLaw.DecMultd77c1e621c

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10000 = 105 := by decide
example : specApply 10000 = applyMultiplier 10000 := agree 10000

end JapanTaxLaw.DecMultd77c1e621c
