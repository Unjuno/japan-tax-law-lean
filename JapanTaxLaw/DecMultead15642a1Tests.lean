import JapanTaxLaw.DecMultead15642a1Spec

namespace JapanTaxLaw.DecMultead15642a1

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 21 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultead15642a1
