import JapanTaxLaw.NotApply2057c3723eSpec

namespace JapanTaxLaw.NotApply2057c3723e

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply2057c3723e
