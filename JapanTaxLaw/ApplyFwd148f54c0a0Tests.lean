import JapanTaxLaw.ApplyFwd148f54c0a0Spec

namespace JapanTaxLaw.ApplyFwd148f54c0a0

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd148f54c0a0
