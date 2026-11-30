import JapanTaxLaw.DecMultc49f316e4fSpec

namespace JapanTaxLaw.DecMultc49f316e4f

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultc49f316e4f
