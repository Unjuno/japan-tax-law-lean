import JapanTaxLaw.NotApplya842a01bd6Spec

namespace JapanTaxLaw.NotApplya842a01bd6

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplya842a01bd6
