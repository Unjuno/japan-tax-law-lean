import JapanTaxLaw.DecMulteea906260aSpec

namespace JapanTaxLaw.DecMulteea906260a

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMulteea906260a
