import JapanTaxLaw.ApplyFwddfaf1f01d0Spec

namespace JapanTaxLaw.ApplyFwddfaf1f01d0

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwddfaf1f01d0
