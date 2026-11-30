import JapanTaxLaw.ApplyFwda5e5d5b1c7Spec

namespace JapanTaxLaw.ApplyFwda5e5d5b1c7

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwda5e5d5b1c7
