import JapanTaxLaw.ApplyFwda411d4d163Spec

namespace JapanTaxLaw.ApplyFwda411d4d163

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda411d4d163
