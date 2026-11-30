import JapanTaxLaw.NotApply668548859aSpec

namespace JapanTaxLaw.NotApply668548859a

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply668548859a
