import JapanTaxLaw.NotApplyac52021adbSpec

namespace JapanTaxLaw.NotApplyac52021adb

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyac52021adb
