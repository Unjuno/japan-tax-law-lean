import JapanTaxLaw.NotApply30dae405f1Spec

namespace JapanTaxLaw.NotApply30dae405f1

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply30dae405f1
