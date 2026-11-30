import JapanTaxLaw.ApplyFwdcbf6a533bcSpec

namespace JapanTaxLaw.ApplyFwdcbf6a533bc

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdcbf6a533bc
