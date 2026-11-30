import JapanTaxLaw.ApplyFwd75e4976d26Spec

namespace JapanTaxLaw.ApplyFwd75e4976d26

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd75e4976d26
