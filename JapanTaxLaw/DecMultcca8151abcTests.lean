import JapanTaxLaw.DecMultcca8151abcSpec

namespace JapanTaxLaw.DecMultcca8151abc

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 7 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultcca8151abc
