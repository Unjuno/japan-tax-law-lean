import JapanTaxLaw.DecMultee378a5737Spec

namespace JapanTaxLaw.DecMultee378a5737

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultee378a5737
