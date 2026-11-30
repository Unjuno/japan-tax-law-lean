import JapanTaxLaw.ApplyFwd7df64f1a47Spec

namespace JapanTaxLaw.ApplyFwd7df64f1a47

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd7df64f1a47
