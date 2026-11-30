import JapanTaxLaw.ApplyFwd508c7fbb81Spec

namespace JapanTaxLaw.ApplyFwd508c7fbb81

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd508c7fbb81
