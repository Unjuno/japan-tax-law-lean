import JapanTaxLaw.NotApply7d079fb70bSpec

namespace JapanTaxLaw.NotApply7d079fb70b

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply7d079fb70b
