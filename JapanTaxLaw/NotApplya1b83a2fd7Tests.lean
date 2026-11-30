import JapanTaxLaw.NotApplya1b83a2fd7Spec

namespace JapanTaxLaw.NotApplya1b83a2fd7

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplya1b83a2fd7
