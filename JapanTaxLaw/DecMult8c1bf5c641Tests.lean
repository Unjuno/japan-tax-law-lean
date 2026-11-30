import JapanTaxLaw.DecMult8c1bf5c641Spec

namespace JapanTaxLaw.DecMult8c1bf5c641

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult8c1bf5c641
