import JapanTaxLaw.NotApply20e536416dSpec

namespace JapanTaxLaw.NotApply20e536416d

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply20e536416d
