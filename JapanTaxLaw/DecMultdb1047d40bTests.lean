import JapanTaxLaw.DecMultdb1047d40bSpec

namespace JapanTaxLaw.DecMultdb1047d40b

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultdb1047d40b
