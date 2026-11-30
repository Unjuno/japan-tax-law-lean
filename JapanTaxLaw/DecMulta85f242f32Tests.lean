import JapanTaxLaw.DecMulta85f242f32Spec

namespace JapanTaxLaw.DecMulta85f242f32

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 25 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMulta85f242f32
