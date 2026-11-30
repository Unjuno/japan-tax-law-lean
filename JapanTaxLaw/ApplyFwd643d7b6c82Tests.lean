import JapanTaxLaw.ApplyFwd643d7b6c82Spec

namespace JapanTaxLaw.ApplyFwd643d7b6c82

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd643d7b6c82
