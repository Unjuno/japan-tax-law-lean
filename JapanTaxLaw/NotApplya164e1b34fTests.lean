import JapanTaxLaw.NotApplya164e1b34fSpec

namespace JapanTaxLaw.NotApplya164e1b34f

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplya164e1b34f
