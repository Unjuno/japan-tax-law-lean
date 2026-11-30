import JapanTaxLaw.NotApply9524f11a6dSpec

namespace JapanTaxLaw.NotApply9524f11a6d

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply9524f11a6d
