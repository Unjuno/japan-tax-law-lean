import JapanTaxLaw.ApplyFwdf1b2af1e7fSpec

namespace JapanTaxLaw.ApplyFwdf1b2af1e7f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf1b2af1e7f
