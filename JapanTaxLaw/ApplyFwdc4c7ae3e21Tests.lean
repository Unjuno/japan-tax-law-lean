import JapanTaxLaw.ApplyFwdc4c7ae3e21Spec

namespace JapanTaxLaw.ApplyFwdc4c7ae3e21

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc4c7ae3e21
