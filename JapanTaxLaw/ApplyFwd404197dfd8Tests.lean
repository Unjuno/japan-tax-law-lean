import JapanTaxLaw.ApplyFwd404197dfd8Spec

namespace JapanTaxLaw.ApplyFwd404197dfd8

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd404197dfd8
