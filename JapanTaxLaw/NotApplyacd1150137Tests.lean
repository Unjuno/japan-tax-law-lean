import JapanTaxLaw.NotApplyacd1150137Spec

namespace JapanTaxLaw.NotApplyacd1150137

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyacd1150137
