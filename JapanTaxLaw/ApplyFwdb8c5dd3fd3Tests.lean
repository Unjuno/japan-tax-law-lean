import JapanTaxLaw.ApplyFwdb8c5dd3fd3Spec

namespace JapanTaxLaw.ApplyFwdb8c5dd3fd3

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb8c5dd3fd3
