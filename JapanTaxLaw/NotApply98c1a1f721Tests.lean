import JapanTaxLaw.NotApply98c1a1f721Spec

namespace JapanTaxLaw.NotApply98c1a1f721

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply98c1a1f721
