import JapanTaxLaw.NotApply7c6c9610a9Spec

namespace JapanTaxLaw.NotApply7c6c9610a9

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply7c6c9610a9
