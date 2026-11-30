import JapanTaxLaw.ApplyFwda6e52e69b1Spec

namespace JapanTaxLaw.ApplyFwda6e52e69b1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda6e52e69b1
