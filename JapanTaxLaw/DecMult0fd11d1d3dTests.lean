import JapanTaxLaw.DecMult0fd11d1d3dSpec

namespace JapanTaxLaw.DecMult0fd11d1d3d

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMult0fd11d1d3d
