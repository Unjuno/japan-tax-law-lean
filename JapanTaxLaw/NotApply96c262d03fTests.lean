import JapanTaxLaw.NotApply96c262d03fSpec

namespace JapanTaxLaw.NotApply96c262d03f

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply96c262d03f
