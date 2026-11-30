import JapanTaxLaw.NotApplyf95a0e6424Spec

namespace JapanTaxLaw.NotApplyf95a0e6424

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyf95a0e6424
