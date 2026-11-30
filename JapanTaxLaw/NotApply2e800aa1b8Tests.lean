import JapanTaxLaw.NotApply2e800aa1b8Spec

namespace JapanTaxLaw.NotApply2e800aa1b8

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply2e800aa1b8
