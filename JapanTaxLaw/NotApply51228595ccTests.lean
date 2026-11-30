import JapanTaxLaw.NotApply51228595ccSpec

namespace JapanTaxLaw.NotApply51228595cc

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply51228595cc
