import JapanTaxLaw.ApplyFwd85a3fae97eSpec

namespace JapanTaxLaw.ApplyFwd85a3fae97e

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd85a3fae97e
