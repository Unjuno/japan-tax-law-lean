import JapanTaxLaw.NotApplye97bb6c5a0Spec

namespace JapanTaxLaw.NotApplye97bb6c5a0

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplye97bb6c5a0
