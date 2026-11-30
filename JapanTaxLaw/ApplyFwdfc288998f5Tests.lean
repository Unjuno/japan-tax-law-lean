import JapanTaxLaw.ApplyFwdfc288998f5Spec

namespace JapanTaxLaw.ApplyFwdfc288998f5

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdfc288998f5
