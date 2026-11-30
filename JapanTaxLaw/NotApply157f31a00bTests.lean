import JapanTaxLaw.NotApply157f31a00bSpec

namespace JapanTaxLaw.NotApply157f31a00b

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply157f31a00b
