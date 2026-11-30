import JapanTaxLaw.DecMultb3ebb8cec6Spec

namespace JapanTaxLaw.DecMultb3ebb8cec6

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultb3ebb8cec6
