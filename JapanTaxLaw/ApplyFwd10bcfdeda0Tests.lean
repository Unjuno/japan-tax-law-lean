import JapanTaxLaw.ApplyFwd10bcfdeda0Spec

namespace JapanTaxLaw.ApplyFwd10bcfdeda0

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd10bcfdeda0
