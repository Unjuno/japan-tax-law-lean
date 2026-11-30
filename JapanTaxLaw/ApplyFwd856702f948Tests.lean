import JapanTaxLaw.ApplyFwd856702f948Spec

namespace JapanTaxLaw.ApplyFwd856702f948

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd856702f948
