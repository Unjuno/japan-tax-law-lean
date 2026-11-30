import JapanTaxLaw.ApplyFwd1f576689d5Spec

namespace JapanTaxLaw.ApplyFwd1f576689d5

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1f576689d5
