import JapanTaxLaw.ApplyFwdb10f358b92Spec

namespace JapanTaxLaw.ApplyFwdb10f358b92

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb10f358b92
