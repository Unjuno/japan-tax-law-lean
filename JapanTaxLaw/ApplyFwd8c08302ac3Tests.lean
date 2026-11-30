import JapanTaxLaw.ApplyFwd8c08302ac3Spec

namespace JapanTaxLaw.ApplyFwd8c08302ac3

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd8c08302ac3
