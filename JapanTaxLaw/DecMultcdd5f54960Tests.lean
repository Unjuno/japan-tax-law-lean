import JapanTaxLaw.DecMultcdd5f54960Spec

namespace JapanTaxLaw.DecMultcdd5f54960

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultcdd5f54960
