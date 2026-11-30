import JapanTaxLaw.ApplyFwd426c2e22f1Spec

namespace JapanTaxLaw.ApplyFwd426c2e22f1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd426c2e22f1
