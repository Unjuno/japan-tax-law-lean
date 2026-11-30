import JapanTaxLaw.NotApply2acf3e6525Spec

namespace JapanTaxLaw.NotApply2acf3e6525

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply2acf3e6525
