import JapanTaxLaw.ApplyFwdbd7f7d4af6Spec

namespace JapanTaxLaw.ApplyFwdbd7f7d4af6

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdbd7f7d4af6
