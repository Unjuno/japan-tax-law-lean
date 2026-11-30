import JapanTaxLaw.NotApply80ebff5c04Spec

namespace JapanTaxLaw.NotApply80ebff5c04

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply80ebff5c04
