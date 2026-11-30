import JapanTaxLaw.ApplyFwdc9ebdb968fSpec

namespace JapanTaxLaw.ApplyFwdc9ebdb968f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc9ebdb968f
