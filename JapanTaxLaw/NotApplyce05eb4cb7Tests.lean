import JapanTaxLaw.NotApplyce05eb4cb7Spec

namespace JapanTaxLaw.NotApplyce05eb4cb7

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyce05eb4cb7
