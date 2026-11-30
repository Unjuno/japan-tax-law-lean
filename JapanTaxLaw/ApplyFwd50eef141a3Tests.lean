import JapanTaxLaw.ApplyFwd50eef141a3Spec

namespace JapanTaxLaw.ApplyFwd50eef141a3

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd50eef141a3
