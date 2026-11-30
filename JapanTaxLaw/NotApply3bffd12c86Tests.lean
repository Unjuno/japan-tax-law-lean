import JapanTaxLaw.NotApply3bffd12c86Spec

namespace JapanTaxLaw.NotApply3bffd12c86

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply3bffd12c86
