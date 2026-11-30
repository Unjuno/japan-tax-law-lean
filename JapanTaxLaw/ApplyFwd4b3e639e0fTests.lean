import JapanTaxLaw.ApplyFwd4b3e639e0fSpec

namespace JapanTaxLaw.ApplyFwd4b3e639e0f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4b3e639e0f
