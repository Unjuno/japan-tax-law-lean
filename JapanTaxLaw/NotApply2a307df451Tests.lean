import JapanTaxLaw.NotApply2a307df451Spec

namespace JapanTaxLaw.NotApply2a307df451

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply2a307df451
