import JapanTaxLaw.NotApply68f46c7093Spec

namespace JapanTaxLaw.NotApply68f46c7093

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply68f46c7093
