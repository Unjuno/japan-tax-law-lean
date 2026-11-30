import JapanTaxLaw.NotApply476faeced4Spec

namespace JapanTaxLaw.NotApply476faeced4

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply476faeced4
