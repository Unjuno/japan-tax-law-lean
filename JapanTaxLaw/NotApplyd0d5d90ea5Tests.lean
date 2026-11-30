import JapanTaxLaw.NotApplyd0d5d90ea5Spec

namespace JapanTaxLaw.NotApplyd0d5d90ea5

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyd0d5d90ea5
