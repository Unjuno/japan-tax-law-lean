import JapanTaxLaw.NotApplyf685990049Spec

namespace JapanTaxLaw.NotApplyf685990049

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyf685990049
