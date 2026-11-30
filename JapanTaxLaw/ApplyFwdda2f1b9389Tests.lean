import JapanTaxLaw.ApplyFwdda2f1b9389Spec

namespace JapanTaxLaw.ApplyFwdda2f1b9389

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdda2f1b9389
