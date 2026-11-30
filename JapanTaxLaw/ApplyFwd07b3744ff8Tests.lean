import JapanTaxLaw.ApplyFwd07b3744ff8Spec

namespace JapanTaxLaw.ApplyFwd07b3744ff8

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd07b3744ff8
