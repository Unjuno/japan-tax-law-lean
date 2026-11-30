import JapanTaxLaw.NotApply1f1a324242Spec

namespace JapanTaxLaw.NotApply1f1a324242

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply1f1a324242
