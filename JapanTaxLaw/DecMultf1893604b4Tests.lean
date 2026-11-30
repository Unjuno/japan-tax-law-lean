import JapanTaxLaw.DecMultf1893604b4Spec

namespace JapanTaxLaw.DecMultf1893604b4

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 135 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultf1893604b4
