import JapanTaxLaw.ApplyFwd655d75ce47Spec

namespace JapanTaxLaw.ApplyFwd655d75ce47

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd655d75ce47
