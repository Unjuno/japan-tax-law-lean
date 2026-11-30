import JapanTaxLaw.ApplyFwd9f737514b4Spec

namespace JapanTaxLaw.ApplyFwd9f737514b4

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd9f737514b4
