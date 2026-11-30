import JapanTaxLaw.ApplyFwd8b1f4f5a60Spec

namespace JapanTaxLaw.ApplyFwd8b1f4f5a60

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd8b1f4f5a60
