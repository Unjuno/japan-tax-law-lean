import JapanTaxLaw.ApplyFwde8f81d9dd2Spec

namespace JapanTaxLaw.ApplyFwde8f81d9dd2

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde8f81d9dd2
