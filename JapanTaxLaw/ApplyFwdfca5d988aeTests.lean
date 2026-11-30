import JapanTaxLaw.ApplyFwdfca5d988aeSpec

namespace JapanTaxLaw.ApplyFwdfca5d988ae

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdfca5d988ae
