import JapanTaxLaw.NotApplydb1f8ce2cbSpec

namespace JapanTaxLaw.NotApplydb1f8ce2cb

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplydb1f8ce2cb
