import JapanTaxLaw.NotApply508b8611aaSpec

namespace JapanTaxLaw.NotApply508b8611aa

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply508b8611aa
