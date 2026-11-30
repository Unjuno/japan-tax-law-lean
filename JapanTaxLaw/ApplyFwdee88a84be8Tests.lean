import JapanTaxLaw.ApplyFwdee88a84be8Spec

namespace JapanTaxLaw.ApplyFwdee88a84be8

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdee88a84be8
