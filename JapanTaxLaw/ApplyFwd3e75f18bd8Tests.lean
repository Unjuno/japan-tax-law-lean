import JapanTaxLaw.ApplyFwd3e75f18bd8Spec

namespace JapanTaxLaw.ApplyFwd3e75f18bd8

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3e75f18bd8
