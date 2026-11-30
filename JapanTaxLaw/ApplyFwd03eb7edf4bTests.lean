import JapanTaxLaw.ApplyFwd03eb7edf4bSpec

namespace JapanTaxLaw.ApplyFwd03eb7edf4b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd03eb7edf4b
