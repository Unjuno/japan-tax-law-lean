import JapanTaxLaw.ApplyFwd716f8608fdSpec

namespace JapanTaxLaw.ApplyFwd716f8608fd

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd716f8608fd
