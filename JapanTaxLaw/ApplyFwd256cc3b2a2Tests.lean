import JapanTaxLaw.ApplyFwd256cc3b2a2Spec

namespace JapanTaxLaw.ApplyFwd256cc3b2a2

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd256cc3b2a2
