import JapanTaxLaw.NotApplyeab03ceda0Spec

namespace JapanTaxLaw.NotApplyeab03ceda0

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyeab03ceda0
