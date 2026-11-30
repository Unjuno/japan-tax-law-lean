import JapanTaxLaw.NotApply1bc915de82Spec

namespace JapanTaxLaw.NotApply1bc915de82

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply1bc915de82
