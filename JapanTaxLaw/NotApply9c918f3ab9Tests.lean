import JapanTaxLaw.NotApply9c918f3ab9Spec

namespace JapanTaxLaw.NotApply9c918f3ab9

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply9c918f3ab9
