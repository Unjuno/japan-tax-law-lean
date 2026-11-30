import JapanTaxLaw.ApplyFwd731b8b41edSpec

namespace JapanTaxLaw.ApplyFwd731b8b41ed

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd731b8b41ed
