import JapanTaxLaw.NotApplyb512fa137aSpec

namespace JapanTaxLaw.NotApplyb512fa137a

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyb512fa137a
