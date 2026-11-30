import JapanTaxLaw.ApplyFwd314209a927Spec

namespace JapanTaxLaw.ApplyFwd314209a927

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd314209a927
