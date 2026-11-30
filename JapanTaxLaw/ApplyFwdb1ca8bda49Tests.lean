import JapanTaxLaw.ApplyFwdb1ca8bda49Spec

namespace JapanTaxLaw.ApplyFwdb1ca8bda49

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb1ca8bda49
