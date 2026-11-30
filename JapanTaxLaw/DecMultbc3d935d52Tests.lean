import JapanTaxLaw.DecMultbc3d935d52Spec

namespace JapanTaxLaw.DecMultbc3d935d52

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultbc3d935d52
