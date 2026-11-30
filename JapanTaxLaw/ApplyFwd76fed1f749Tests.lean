import JapanTaxLaw.ApplyFwd76fed1f749Spec

namespace JapanTaxLaw.ApplyFwd76fed1f749

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd76fed1f749
