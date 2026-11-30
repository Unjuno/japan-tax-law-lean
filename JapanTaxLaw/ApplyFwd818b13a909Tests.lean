import JapanTaxLaw.ApplyFwd818b13a909Spec

namespace JapanTaxLaw.ApplyFwd818b13a909

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd818b13a909
