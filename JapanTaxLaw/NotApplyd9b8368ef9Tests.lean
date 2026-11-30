import JapanTaxLaw.NotApplyd9b8368ef9Spec

namespace JapanTaxLaw.NotApplyd9b8368ef9

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyd9b8368ef9
