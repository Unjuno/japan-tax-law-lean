import JapanTaxLaw.NotApplycd546b67c9Spec

namespace JapanTaxLaw.NotApplycd546b67c9

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplycd546b67c9
