import JapanTaxLaw.NotApplyc3f4e9b455Spec

namespace JapanTaxLaw.NotApplyc3f4e9b455

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyc3f4e9b455
