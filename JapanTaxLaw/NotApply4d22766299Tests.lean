import JapanTaxLaw.NotApply4d22766299Spec

namespace JapanTaxLaw.NotApply4d22766299

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply4d22766299
