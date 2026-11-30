import JapanTaxLaw.DecMult96230a4d3eSpec

namespace JapanTaxLaw.DecMult96230a4d3e

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult96230a4d3e
