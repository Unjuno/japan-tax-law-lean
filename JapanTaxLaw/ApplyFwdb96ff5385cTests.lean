import JapanTaxLaw.ApplyFwdb96ff5385cSpec

namespace JapanTaxLaw.ApplyFwdb96ff5385c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb96ff5385c
