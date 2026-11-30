import JapanTaxLaw.ApplyFwd984e3c28a4Spec

namespace JapanTaxLaw.ApplyFwd984e3c28a4

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd984e3c28a4
