import JapanTaxLaw.NotApplybb70792ca2Spec

namespace JapanTaxLaw.NotApplybb70792ca2

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplybb70792ca2
