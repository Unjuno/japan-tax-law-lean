import JapanTaxLaw.NotApply281dcfac5bSpec

namespace JapanTaxLaw.NotApply281dcfac5b

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply281dcfac5b
