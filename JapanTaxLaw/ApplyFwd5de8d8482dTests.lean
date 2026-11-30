import JapanTaxLaw.ApplyFwd5de8d8482dSpec

namespace JapanTaxLaw.ApplyFwd5de8d8482d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd5de8d8482d
