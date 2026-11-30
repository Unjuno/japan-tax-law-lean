import JapanTaxLaw.ApplyFwda686e7de4dSpec

namespace JapanTaxLaw.ApplyFwda686e7de4d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda686e7de4d
