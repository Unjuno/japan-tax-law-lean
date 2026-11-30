import JapanTaxLaw.ApplyFwd72a0144948Spec

namespace JapanTaxLaw.ApplyFwd72a0144948

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd72a0144948
