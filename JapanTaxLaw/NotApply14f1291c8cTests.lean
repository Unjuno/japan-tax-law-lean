import JapanTaxLaw.NotApply14f1291c8cSpec

namespace JapanTaxLaw.NotApply14f1291c8c

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply14f1291c8c
