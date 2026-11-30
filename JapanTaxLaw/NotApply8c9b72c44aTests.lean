import JapanTaxLaw.NotApply8c9b72c44aSpec

namespace JapanTaxLaw.NotApply8c9b72c44a

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply8c9b72c44a
