import JapanTaxLaw.ApplyFwdc26c600a6fSpec

namespace JapanTaxLaw.ApplyFwdc26c600a6f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc26c600a6f
