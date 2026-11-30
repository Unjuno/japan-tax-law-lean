import JapanTaxLaw.ApplyFwd15f2552351Spec

namespace JapanTaxLaw.ApplyFwd15f2552351

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd15f2552351
