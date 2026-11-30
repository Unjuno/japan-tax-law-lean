import JapanTaxLaw.NotApply441bb0901dSpec

namespace JapanTaxLaw.NotApply441bb0901d

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply441bb0901d
