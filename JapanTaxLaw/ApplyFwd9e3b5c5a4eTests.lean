import JapanTaxLaw.ApplyFwd9e3b5c5a4eSpec

namespace JapanTaxLaw.ApplyFwd9e3b5c5a4e

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd9e3b5c5a4e
