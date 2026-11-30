import JapanTaxLaw.NotApply14b38ee0d8Spec

namespace JapanTaxLaw.NotApply14b38ee0d8

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply14b38ee0d8
