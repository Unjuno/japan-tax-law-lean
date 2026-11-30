import JapanTaxLaw.ApplyFwdb79b31e06aSpec

namespace JapanTaxLaw.ApplyFwdb79b31e06a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb79b31e06a
