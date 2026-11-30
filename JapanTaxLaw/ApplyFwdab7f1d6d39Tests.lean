import JapanTaxLaw.ApplyFwdab7f1d6d39Spec

namespace JapanTaxLaw.ApplyFwdab7f1d6d39

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdab7f1d6d39
