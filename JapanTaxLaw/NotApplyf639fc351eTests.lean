import JapanTaxLaw.NotApplyf639fc351eSpec

namespace JapanTaxLaw.NotApplyf639fc351e

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyf639fc351e
