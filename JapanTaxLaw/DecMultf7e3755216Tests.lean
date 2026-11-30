import JapanTaxLaw.DecMultf7e3755216Spec

namespace JapanTaxLaw.DecMultf7e3755216

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultf7e3755216
