import JapanTaxLaw.ApplyFwd72910b3222Spec

namespace JapanTaxLaw.ApplyFwd72910b3222

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd72910b3222
