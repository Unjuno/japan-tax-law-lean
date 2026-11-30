import JapanTaxLaw.NotApplya7892b8b54Spec

namespace JapanTaxLaw.NotApplya7892b8b54

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplya7892b8b54
