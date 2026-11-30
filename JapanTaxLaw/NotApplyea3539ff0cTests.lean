import JapanTaxLaw.NotApplyea3539ff0cSpec

namespace JapanTaxLaw.NotApplyea3539ff0c

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyea3539ff0c
