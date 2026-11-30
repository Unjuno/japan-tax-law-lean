import JapanTaxLaw.ApplyFwdf10a73f91aSpec

namespace JapanTaxLaw.ApplyFwdf10a73f91a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf10a73f91a
