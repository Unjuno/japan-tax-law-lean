import JapanTaxLaw.DecMultb16769af9bSpec

namespace JapanTaxLaw.DecMultb16769af9b

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultb16769af9b
