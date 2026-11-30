import JapanTaxLaw.DecMult6b4b5206e4Spec

namespace JapanTaxLaw.DecMult6b4b5206e4

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMult6b4b5206e4
