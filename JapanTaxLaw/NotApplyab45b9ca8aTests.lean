import JapanTaxLaw.NotApplyab45b9ca8aSpec

namespace JapanTaxLaw.NotApplyab45b9ca8a

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyab45b9ca8a
