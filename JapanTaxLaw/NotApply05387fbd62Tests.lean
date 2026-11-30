import JapanTaxLaw.NotApply05387fbd62Spec

namespace JapanTaxLaw.NotApply05387fbd62

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply05387fbd62
