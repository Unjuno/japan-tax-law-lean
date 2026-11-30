import JapanTaxLaw.ApplyFwd036bddc8d8Spec

namespace JapanTaxLaw.ApplyFwd036bddc8d8

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd036bddc8d8
