import JapanTaxLaw.ApplyFwd83a0d59b22Spec

namespace JapanTaxLaw.ApplyFwd83a0d59b22

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd83a0d59b22
