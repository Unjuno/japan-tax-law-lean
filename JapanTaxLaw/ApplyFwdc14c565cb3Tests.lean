import JapanTaxLaw.ApplyFwdc14c565cb3Spec

namespace JapanTaxLaw.ApplyFwdc14c565cb3

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc14c565cb3
