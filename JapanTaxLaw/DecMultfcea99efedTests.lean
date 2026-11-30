import JapanTaxLaw.DecMultfcea99efedSpec

namespace JapanTaxLaw.DecMultfcea99efed

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier 10 = 8 := by decide
example : specApply 10 = applyMultiplier 10 := agree 10

end JapanTaxLaw.DecMultfcea99efed
