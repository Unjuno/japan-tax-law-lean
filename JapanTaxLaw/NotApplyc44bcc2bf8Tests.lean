import JapanTaxLaw.NotApplyc44bcc2bf8Spec

namespace JapanTaxLaw.NotApplyc44bcc2bf8

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyc44bcc2bf8
