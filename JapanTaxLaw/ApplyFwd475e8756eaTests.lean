import JapanTaxLaw.ApplyFwd475e8756eaSpec

namespace JapanTaxLaw.ApplyFwd475e8756ea

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd475e8756ea
