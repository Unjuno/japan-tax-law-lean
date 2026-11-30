import JapanTaxLaw.ApplyFwd4702e87606Spec

namespace JapanTaxLaw.ApplyFwd4702e87606

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4702e87606
