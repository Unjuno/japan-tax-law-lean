import JapanTaxLaw.NotApply44cfd2adbdSpec

namespace JapanTaxLaw.NotApply44cfd2adbd

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply44cfd2adbd
