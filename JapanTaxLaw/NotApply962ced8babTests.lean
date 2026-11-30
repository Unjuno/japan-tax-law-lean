import JapanTaxLaw.NotApply962ced8babSpec

namespace JapanTaxLaw.NotApply962ced8bab

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply962ced8bab
