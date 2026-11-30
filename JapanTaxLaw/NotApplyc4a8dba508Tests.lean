import JapanTaxLaw.NotApplyc4a8dba508Spec

namespace JapanTaxLaw.NotApplyc4a8dba508

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyc4a8dba508
