import JapanTaxLaw.NotApply242e1a7270Spec

namespace JapanTaxLaw.NotApply242e1a7270

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply242e1a7270
