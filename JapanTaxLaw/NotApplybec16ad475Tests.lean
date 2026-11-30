import JapanTaxLaw.NotApplybec16ad475Spec

namespace JapanTaxLaw.NotApplybec16ad475

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplybec16ad475
