import JapanTaxLaw.NotApply3f260815d4Spec

namespace JapanTaxLaw.NotApply3f260815d4

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply3f260815d4
