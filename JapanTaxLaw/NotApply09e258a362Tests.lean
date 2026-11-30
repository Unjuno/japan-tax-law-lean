import JapanTaxLaw.NotApply09e258a362Spec

namespace JapanTaxLaw.NotApply09e258a362

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply09e258a362
