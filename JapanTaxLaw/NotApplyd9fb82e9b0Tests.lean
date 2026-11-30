import JapanTaxLaw.NotApplyd9fb82e9b0Spec

namespace JapanTaxLaw.NotApplyd9fb82e9b0

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyd9fb82e9b0
