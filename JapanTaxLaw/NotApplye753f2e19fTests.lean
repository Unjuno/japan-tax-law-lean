import JapanTaxLaw.NotApplye753f2e19fSpec

namespace JapanTaxLaw.NotApplye753f2e19f

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplye753f2e19f
