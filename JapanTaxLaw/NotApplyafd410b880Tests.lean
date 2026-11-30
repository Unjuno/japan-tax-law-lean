import JapanTaxLaw.NotApplyafd410b880Spec

namespace JapanTaxLaw.NotApplyafd410b880

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyafd410b880
