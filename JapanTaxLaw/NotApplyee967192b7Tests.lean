import JapanTaxLaw.NotApplyee967192b7Spec

namespace JapanTaxLaw.NotApplyee967192b7

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyee967192b7
