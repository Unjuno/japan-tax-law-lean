import JapanTaxLaw.ApplyFwd50fcf6265fSpec

namespace JapanTaxLaw.ApplyFwd50fcf6265f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd50fcf6265f
