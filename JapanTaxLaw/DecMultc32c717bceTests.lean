import JapanTaxLaw.DecMultc32c717bceSpec

namespace JapanTaxLaw.DecMultc32c717bce

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 100 = 95 := by decide
example : specApply 100 = applyMultiplier 100 := agree 100

end JapanTaxLaw.DecMultc32c717bce
