import JapanTaxLaw.ApplyFwd60b1d2e091Spec

namespace JapanTaxLaw.ApplyFwd60b1d2e091

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd60b1d2e091
