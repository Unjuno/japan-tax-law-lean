import JapanTaxLaw.NotApply23bd9b8e81Spec

namespace JapanTaxLaw.NotApply23bd9b8e81

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply23bd9b8e81
