import JapanTaxLaw.NotApply54b8044322Spec

namespace JapanTaxLaw.NotApply54b8044322

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply54b8044322
