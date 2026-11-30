import JapanTaxLaw.NotApply7ad1f54e2fSpec

namespace JapanTaxLaw.NotApply7ad1f54e2f

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply7ad1f54e2f
