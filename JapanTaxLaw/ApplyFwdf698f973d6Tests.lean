import JapanTaxLaw.ApplyFwdf698f973d6Spec

namespace JapanTaxLaw.ApplyFwdf698f973d6

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf698f973d6
