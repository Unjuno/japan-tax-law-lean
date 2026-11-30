import JapanTaxLaw.ApplyFwdb318fc21e8Spec

namespace JapanTaxLaw.ApplyFwdb318fc21e8

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb318fc21e8
