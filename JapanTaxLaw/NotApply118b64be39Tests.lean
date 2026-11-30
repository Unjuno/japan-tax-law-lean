import JapanTaxLaw.NotApply118b64be39Spec

namespace JapanTaxLaw.NotApply118b64be39

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply118b64be39
