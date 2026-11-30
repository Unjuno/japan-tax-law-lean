import JapanTaxLaw.ApplyFwd30fbc3af67Spec

namespace JapanTaxLaw.ApplyFwd30fbc3af67

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd30fbc3af67
