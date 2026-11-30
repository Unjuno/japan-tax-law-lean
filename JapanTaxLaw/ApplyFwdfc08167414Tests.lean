import JapanTaxLaw.ApplyFwdfc08167414Spec

namespace JapanTaxLaw.ApplyFwdfc08167414

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdfc08167414
