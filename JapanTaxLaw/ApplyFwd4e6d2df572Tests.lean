import JapanTaxLaw.ApplyFwd4e6d2df572Spec

namespace JapanTaxLaw.ApplyFwd4e6d2df572

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4e6d2df572
