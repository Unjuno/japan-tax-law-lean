import JapanTaxLaw.DecMultfe4e85a802Spec

namespace JapanTaxLaw.DecMultfe4e85a802

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultfe4e85a802
