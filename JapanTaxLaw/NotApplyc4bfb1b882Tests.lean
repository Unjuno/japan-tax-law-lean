import JapanTaxLaw.NotApplyc4bfb1b882Spec

namespace JapanTaxLaw.NotApplyc4bfb1b882

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyc4bfb1b882
