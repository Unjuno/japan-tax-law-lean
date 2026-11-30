import JapanTaxLaw.NotApply02c5bd458cSpec

namespace JapanTaxLaw.NotApply02c5bd458c

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply02c5bd458c
