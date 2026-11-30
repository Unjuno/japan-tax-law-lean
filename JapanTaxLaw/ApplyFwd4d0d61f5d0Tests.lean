import JapanTaxLaw.ApplyFwd4d0d61f5d0Spec

namespace JapanTaxLaw.ApplyFwd4d0d61f5d0

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4d0d61f5d0
