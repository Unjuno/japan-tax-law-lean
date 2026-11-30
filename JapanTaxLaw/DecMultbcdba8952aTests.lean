import JapanTaxLaw.DecMultbcdba8952aSpec

namespace JapanTaxLaw.DecMultbcdba8952a

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultbcdba8952a
