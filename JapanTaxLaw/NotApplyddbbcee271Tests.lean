import JapanTaxLaw.NotApplyddbbcee271Spec

namespace JapanTaxLaw.NotApplyddbbcee271

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyddbbcee271
