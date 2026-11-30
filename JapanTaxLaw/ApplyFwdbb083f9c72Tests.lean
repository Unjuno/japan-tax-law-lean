import JapanTaxLaw.ApplyFwdbb083f9c72Spec

namespace JapanTaxLaw.ApplyFwdbb083f9c72

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdbb083f9c72
