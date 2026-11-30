import JapanTaxLaw.ApplyFwd3fd85628f8Spec

namespace JapanTaxLaw.ApplyFwd3fd85628f8

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3fd85628f8
