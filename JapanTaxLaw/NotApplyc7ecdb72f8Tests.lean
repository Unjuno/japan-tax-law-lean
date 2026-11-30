import JapanTaxLaw.NotApplyc7ecdb72f8Spec

namespace JapanTaxLaw.NotApplyc7ecdb72f8

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyc7ecdb72f8
