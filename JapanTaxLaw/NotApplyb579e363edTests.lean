import JapanTaxLaw.NotApplyb579e363edSpec

namespace JapanTaxLaw.NotApplyb579e363ed

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyb579e363ed
