import JapanTaxLaw.NotApplyf250086169Spec

namespace JapanTaxLaw.NotApplyf250086169

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyf250086169
