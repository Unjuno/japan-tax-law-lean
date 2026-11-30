import JapanTaxLaw.NotApply66d01a54a3Spec

namespace JapanTaxLaw.NotApply66d01a54a3

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply66d01a54a3
