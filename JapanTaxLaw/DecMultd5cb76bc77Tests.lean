import JapanTaxLaw.DecMultd5cb76bc77Spec

namespace JapanTaxLaw.DecMultd5cb76bc77

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 5 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultd5cb76bc77
