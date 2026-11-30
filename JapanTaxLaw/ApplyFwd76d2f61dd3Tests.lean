import JapanTaxLaw.ApplyFwd76d2f61dd3Spec

namespace JapanTaxLaw.ApplyFwd76d2f61dd3

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd76d2f61dd3
