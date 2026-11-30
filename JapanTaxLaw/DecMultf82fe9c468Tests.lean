import JapanTaxLaw.DecMultf82fe9c468Spec

namespace JapanTaxLaw.DecMultf82fe9c468

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 6 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultf82fe9c468
