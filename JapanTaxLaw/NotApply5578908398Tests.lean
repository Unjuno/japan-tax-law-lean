import JapanTaxLaw.NotApply5578908398Spec

namespace JapanTaxLaw.NotApply5578908398

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply5578908398
