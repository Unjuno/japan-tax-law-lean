import JapanTaxLaw.NotApply675e1b1176Spec

namespace JapanTaxLaw.NotApply675e1b1176

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply675e1b1176
