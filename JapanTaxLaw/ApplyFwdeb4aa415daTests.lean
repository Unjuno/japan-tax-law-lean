import JapanTaxLaw.ApplyFwdeb4aa415daSpec

namespace JapanTaxLaw.ApplyFwdeb4aa415da

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdeb4aa415da
