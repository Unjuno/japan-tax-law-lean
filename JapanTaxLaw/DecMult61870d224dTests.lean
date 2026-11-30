import JapanTaxLaw.DecMult61870d224dSpec

namespace JapanTaxLaw.DecMult61870d224d

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult61870d224d
