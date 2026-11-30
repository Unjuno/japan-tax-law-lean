import JapanTaxLaw.NotApply63e5175358Spec

namespace JapanTaxLaw.NotApply63e5175358

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply63e5175358
