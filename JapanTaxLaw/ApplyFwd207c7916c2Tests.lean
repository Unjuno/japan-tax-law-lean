import JapanTaxLaw.ApplyFwd207c7916c2Spec

namespace JapanTaxLaw.ApplyFwd207c7916c2

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd207c7916c2
