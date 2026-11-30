import JapanTaxLaw.NotApplyadc2255d90Spec

namespace JapanTaxLaw.NotApplyadc2255d90

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyadc2255d90
