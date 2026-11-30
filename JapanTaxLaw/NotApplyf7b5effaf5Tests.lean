import JapanTaxLaw.NotApplyf7b5effaf5Spec

namespace JapanTaxLaw.NotApplyf7b5effaf5

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyf7b5effaf5
