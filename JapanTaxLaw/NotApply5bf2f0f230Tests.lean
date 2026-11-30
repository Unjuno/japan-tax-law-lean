import JapanTaxLaw.NotApply5bf2f0f230Spec

namespace JapanTaxLaw.NotApply5bf2f0f230

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply5bf2f0f230
