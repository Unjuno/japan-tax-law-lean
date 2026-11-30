import JapanTaxLaw.DecMultd587c08a46Spec

namespace JapanTaxLaw.DecMultd587c08a46

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultd587c08a46
