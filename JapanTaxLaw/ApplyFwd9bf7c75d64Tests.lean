import JapanTaxLaw.ApplyFwd9bf7c75d64Spec

namespace JapanTaxLaw.ApplyFwd9bf7c75d64

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd9bf7c75d64
