import JapanTaxLaw.ApplyFwd20f1f47cedSpec

namespace JapanTaxLaw.ApplyFwd20f1f47ced

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd20f1f47ced
