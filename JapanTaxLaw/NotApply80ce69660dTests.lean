import JapanTaxLaw.NotApply80ce69660dSpec

namespace JapanTaxLaw.NotApply80ce69660d

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply80ce69660d
