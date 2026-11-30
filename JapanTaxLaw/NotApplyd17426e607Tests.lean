import JapanTaxLaw.NotApplyd17426e607Spec

namespace JapanTaxLaw.NotApplyd17426e607

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyd17426e607
