import JapanTaxLaw.NotApply212255dd3cSpec

namespace JapanTaxLaw.NotApply212255dd3c

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply212255dd3c
