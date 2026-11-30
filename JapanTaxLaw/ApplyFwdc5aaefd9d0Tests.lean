import JapanTaxLaw.ApplyFwdc5aaefd9d0Spec

namespace JapanTaxLaw.ApplyFwdc5aaefd9d0

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc5aaefd9d0
