import JapanTaxLaw.NotApply6bd4008fa4Spec

namespace JapanTaxLaw.NotApply6bd4008fa4

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply6bd4008fa4
