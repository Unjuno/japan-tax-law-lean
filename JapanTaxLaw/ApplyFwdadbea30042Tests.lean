import JapanTaxLaw.ApplyFwdadbea30042Spec

namespace JapanTaxLaw.ApplyFwdadbea30042

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdadbea30042
