import JapanTaxLaw.NotApply060c4e5e7cSpec

namespace JapanTaxLaw.NotApply060c4e5e7c

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply060c4e5e7c
