import JapanTaxLaw.NotApply53602e2cabSpec

namespace JapanTaxLaw.NotApply53602e2cab

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply53602e2cab
