import JapanTaxLaw.DecMultd613e379d4Spec

namespace JapanTaxLaw.DecMultd613e379d4

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 75 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultd613e379d4
