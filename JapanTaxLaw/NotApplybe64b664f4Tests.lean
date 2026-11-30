import JapanTaxLaw.NotApplybe64b664f4Spec

namespace JapanTaxLaw.NotApplybe64b664f4

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplybe64b664f4
