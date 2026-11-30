import JapanTaxLaw.ApplyFwd6b602ad495Spec

namespace JapanTaxLaw.ApplyFwd6b602ad495

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd6b602ad495
