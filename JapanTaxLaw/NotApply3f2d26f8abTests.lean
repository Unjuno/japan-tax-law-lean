import JapanTaxLaw.NotApply3f2d26f8abSpec

namespace JapanTaxLaw.NotApply3f2d26f8ab

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply3f2d26f8ab
