import JapanTaxLaw.NotApplydb20501ad5Spec

namespace JapanTaxLaw.NotApplydb20501ad5

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplydb20501ad5
