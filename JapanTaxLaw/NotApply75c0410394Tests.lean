import JapanTaxLaw.NotApply75c0410394Spec

namespace JapanTaxLaw.NotApply75c0410394

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply75c0410394
