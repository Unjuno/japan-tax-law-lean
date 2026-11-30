import JapanTaxLaw.DecMult5355ac9b2dSpec

namespace JapanTaxLaw.DecMult5355ac9b2d

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 1000 = 375 := by decide
example : specApply 1000 = applyMultiplier 1000 := agree 1000

end JapanTaxLaw.DecMult5355ac9b2d
