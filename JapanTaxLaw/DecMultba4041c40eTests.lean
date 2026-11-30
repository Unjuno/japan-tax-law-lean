import JapanTaxLaw.DecMultba4041c40eSpec

namespace JapanTaxLaw.DecMultba4041c40e

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 1000 = 375 := by decide
example : specApply 1000 = applyMultiplier 1000 := agree 1000

end JapanTaxLaw.DecMultba4041c40e
