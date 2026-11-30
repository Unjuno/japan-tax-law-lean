import JapanTaxLaw.NotApply6396afde66Spec

namespace JapanTaxLaw.NotApply6396afde66

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply6396afde66
