import JapanTaxLaw.ApplyFwd4eaadab70fSpec

namespace JapanTaxLaw.ApplyFwd4eaadab70f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4eaadab70f
