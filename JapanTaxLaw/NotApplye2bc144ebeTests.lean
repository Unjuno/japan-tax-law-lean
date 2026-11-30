import JapanTaxLaw.NotApplye2bc144ebeSpec

namespace JapanTaxLaw.NotApplye2bc144ebe

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplye2bc144ebe
