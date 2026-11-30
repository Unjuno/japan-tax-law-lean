import JapanTaxLaw.DecMultcfeb82d7ddSpec

namespace JapanTaxLaw.DecMultcfeb82d7dd

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 3 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultcfeb82d7dd
