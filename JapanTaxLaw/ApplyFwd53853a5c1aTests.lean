import JapanTaxLaw.ApplyFwd53853a5c1aSpec

namespace JapanTaxLaw.ApplyFwd53853a5c1a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd53853a5c1a
