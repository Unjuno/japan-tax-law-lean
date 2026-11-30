import JapanTaxLaw.NotApply5b9a6330e7Spec

namespace JapanTaxLaw.NotApply5b9a6330e7

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply5b9a6330e7
