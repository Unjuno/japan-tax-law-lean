import JapanTaxLaw.NotApply7aecfd9cf2Spec

namespace JapanTaxLaw.NotApply7aecfd9cf2

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply7aecfd9cf2
