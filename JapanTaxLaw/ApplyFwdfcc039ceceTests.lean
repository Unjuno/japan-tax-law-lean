import JapanTaxLaw.ApplyFwdfcc039ceceSpec

namespace JapanTaxLaw.ApplyFwdfcc039cece

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdfcc039cece
