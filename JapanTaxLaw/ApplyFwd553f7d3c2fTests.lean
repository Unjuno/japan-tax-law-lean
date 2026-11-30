import JapanTaxLaw.ApplyFwd553f7d3c2fSpec

namespace JapanTaxLaw.ApplyFwd553f7d3c2f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd553f7d3c2f
