import JapanTaxLaw.NotApplycc457c8335Spec

namespace JapanTaxLaw.NotApplycc457c8335

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplycc457c8335
