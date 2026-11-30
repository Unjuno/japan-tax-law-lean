import JapanTaxLaw.NotApplyd1cec386b2Spec

namespace JapanTaxLaw.NotApplyd1cec386b2

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyd1cec386b2
