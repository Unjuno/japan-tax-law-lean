import JapanTaxLaw.NotApplyf257e22203Spec

namespace JapanTaxLaw.NotApplyf257e22203

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyf257e22203
