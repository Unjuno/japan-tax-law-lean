import JapanTaxLaw.ApplyFwdc685e110e0Spec

namespace JapanTaxLaw.ApplyFwdc685e110e0

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc685e110e0
