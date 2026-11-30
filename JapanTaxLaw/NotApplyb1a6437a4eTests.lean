import JapanTaxLaw.NotApplyb1a6437a4eSpec

namespace JapanTaxLaw.NotApplyb1a6437a4e

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyb1a6437a4e
