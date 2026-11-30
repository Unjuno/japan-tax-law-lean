import JapanTaxLaw.DecMultae308a64caSpec

namespace JapanTaxLaw.DecMultae308a64ca

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 15 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultae308a64ca
