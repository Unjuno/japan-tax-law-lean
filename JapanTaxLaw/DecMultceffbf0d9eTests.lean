import JapanTaxLaw.DecMultceffbf0d9eSpec

namespace JapanTaxLaw.DecMultceffbf0d9e

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 25 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultceffbf0d9e
