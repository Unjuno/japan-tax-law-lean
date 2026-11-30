import JapanTaxLaw.ApplyFwda9b8f34a82Spec

namespace JapanTaxLaw.ApplyFwda9b8f34a82

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda9b8f34a82
