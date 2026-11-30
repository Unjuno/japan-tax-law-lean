import JapanTaxLaw.DecMultbdb3ab9179Spec

namespace JapanTaxLaw.DecMultbdb3ab9179

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 25 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultbdb3ab9179
