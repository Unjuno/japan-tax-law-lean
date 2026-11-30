import JapanTaxLaw.DecMultee07fda0a4Spec

namespace JapanTaxLaw.DecMultee07fda0a4

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultee07fda0a4
