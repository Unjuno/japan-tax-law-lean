import JapanTaxLaw.ApplyFwdc62aa9435aSpec

namespace JapanTaxLaw.ApplyFwdc62aa9435a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc62aa9435a
