import JapanTaxLaw.NotApply1827c5e00aSpec

namespace JapanTaxLaw.NotApply1827c5e00a

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply1827c5e00a
