import JapanTaxLaw.ApplyFwdb9d31cb2e1Spec

namespace JapanTaxLaw.ApplyFwdb9d31cb2e1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb9d31cb2e1
