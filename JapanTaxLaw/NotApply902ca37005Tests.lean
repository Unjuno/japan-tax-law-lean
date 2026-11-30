import JapanTaxLaw.NotApply902ca37005Spec

namespace JapanTaxLaw.NotApply902ca37005

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply902ca37005
