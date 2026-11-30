import JapanTaxLaw.ApplyFwd677f654ed5Spec

namespace JapanTaxLaw.ApplyFwd677f654ed5

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd677f654ed5
