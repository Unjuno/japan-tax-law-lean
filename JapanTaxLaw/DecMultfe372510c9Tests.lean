import JapanTaxLaw.DecMultfe372510c9Spec

namespace JapanTaxLaw.DecMultfe372510c9

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultfe372510c9
