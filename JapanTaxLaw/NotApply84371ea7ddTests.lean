import JapanTaxLaw.NotApply84371ea7ddSpec

namespace JapanTaxLaw.NotApply84371ea7dd

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply84371ea7dd
