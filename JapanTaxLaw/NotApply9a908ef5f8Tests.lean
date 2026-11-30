import JapanTaxLaw.NotApply9a908ef5f8Spec

namespace JapanTaxLaw.NotApply9a908ef5f8

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply9a908ef5f8
