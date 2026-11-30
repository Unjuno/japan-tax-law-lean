import JapanTaxLaw.NotApplyd134bc5c00Spec

namespace JapanTaxLaw.NotApplyd134bc5c00

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyd134bc5c00
