import JapanTaxLaw.DecMultdb5a8f9201Spec

namespace JapanTaxLaw.DecMultdb5a8f9201

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultdb5a8f9201
