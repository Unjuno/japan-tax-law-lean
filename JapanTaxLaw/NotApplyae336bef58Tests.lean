import JapanTaxLaw.NotApplyae336bef58Spec

namespace JapanTaxLaw.NotApplyae336bef58

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyae336bef58
