import JapanTaxLaw.DecMultfab8c63e01Spec

namespace JapanTaxLaw.DecMultfab8c63e01

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultfab8c63e01
