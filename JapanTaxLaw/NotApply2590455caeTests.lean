import JapanTaxLaw.NotApply2590455caeSpec

namespace JapanTaxLaw.NotApply2590455cae

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply2590455cae
