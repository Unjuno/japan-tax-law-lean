import JapanTaxLaw.ApplyFwdcdfc7d67e4Spec

namespace JapanTaxLaw.ApplyFwdcdfc7d67e4

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdcdfc7d67e4
