import JapanTaxLaw.NotApplye390e237a9Spec

namespace JapanTaxLaw.NotApplye390e237a9

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplye390e237a9
