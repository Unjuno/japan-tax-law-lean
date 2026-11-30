import JapanTaxLaw.NotApply5418810456Spec

namespace JapanTaxLaw.NotApply5418810456

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply5418810456
