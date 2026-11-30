import JapanTaxLaw.ApplyFwdc951d36af8Spec

namespace JapanTaxLaw.ApplyFwdc951d36af8

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc951d36af8
