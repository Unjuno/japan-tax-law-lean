import JapanTaxLaw.NotApply12309c5641Spec

namespace JapanTaxLaw.NotApply12309c5641

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply12309c5641
