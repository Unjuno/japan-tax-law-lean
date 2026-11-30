import JapanTaxLaw.ApplyFwdbfa060aa9aSpec

namespace JapanTaxLaw.ApplyFwdbfa060aa9a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdbfa060aa9a
