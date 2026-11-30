import JapanTaxLaw.NotApplyf40fed89f3Spec

namespace JapanTaxLaw.NotApplyf40fed89f3

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyf40fed89f3
