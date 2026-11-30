import JapanTaxLaw.ApplyFwd5d9e7fbbf2Spec

namespace JapanTaxLaw.ApplyFwd5d9e7fbbf2

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5d9e7fbbf2
