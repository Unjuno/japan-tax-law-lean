import JapanTaxLaw.DecMultcfcb1b1dfeSpec

namespace JapanTaxLaw.DecMultcfcb1b1dfe

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultcfcb1b1dfe
