import JapanTaxLaw.NotApply0f087e1e24Spec

namespace JapanTaxLaw.NotApply0f087e1e24

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply0f087e1e24
