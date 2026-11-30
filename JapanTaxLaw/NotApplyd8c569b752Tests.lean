import JapanTaxLaw.NotApplyd8c569b752Spec

namespace JapanTaxLaw.NotApplyd8c569b752

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyd8c569b752
