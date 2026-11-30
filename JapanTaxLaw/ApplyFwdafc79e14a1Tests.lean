import JapanTaxLaw.ApplyFwdafc79e14a1Spec

namespace JapanTaxLaw.ApplyFwdafc79e14a1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdafc79e14a1
