import JapanTaxLaw.NotApply1bdee9681cSpec

namespace JapanTaxLaw.NotApply1bdee9681c

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply1bdee9681c
