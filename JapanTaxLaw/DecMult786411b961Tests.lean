import JapanTaxLaw.DecMult786411b961Spec

namespace JapanTaxLaw.DecMult786411b961

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult786411b961
