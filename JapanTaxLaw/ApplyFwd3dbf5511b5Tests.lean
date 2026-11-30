import JapanTaxLaw.ApplyFwd3dbf5511b5Spec

namespace JapanTaxLaw.ApplyFwd3dbf5511b5

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3dbf5511b5
