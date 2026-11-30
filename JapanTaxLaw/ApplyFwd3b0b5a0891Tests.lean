import JapanTaxLaw.ApplyFwd3b0b5a0891Spec

namespace JapanTaxLaw.ApplyFwd3b0b5a0891

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3b0b5a0891
