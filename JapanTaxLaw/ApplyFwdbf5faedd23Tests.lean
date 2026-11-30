import JapanTaxLaw.ApplyFwdbf5faedd23Spec

namespace JapanTaxLaw.ApplyFwdbf5faedd23

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdbf5faedd23
