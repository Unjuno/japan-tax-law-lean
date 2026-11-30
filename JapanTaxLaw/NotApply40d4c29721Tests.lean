import JapanTaxLaw.NotApply40d4c29721Spec

namespace JapanTaxLaw.NotApply40d4c29721

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply40d4c29721
