import JapanTaxLaw.NotApply970668a439Spec

namespace JapanTaxLaw.NotApply970668a439

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply970668a439
