import JapanTaxLaw.NotApplya89fd5eebbSpec

namespace JapanTaxLaw.NotApplya89fd5eebb

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplya89fd5eebb
