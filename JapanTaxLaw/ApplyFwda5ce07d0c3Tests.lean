import JapanTaxLaw.ApplyFwda5ce07d0c3Spec

namespace JapanTaxLaw.ApplyFwda5ce07d0c3

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda5ce07d0c3
