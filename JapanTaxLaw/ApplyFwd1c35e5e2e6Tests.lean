import JapanTaxLaw.ApplyFwd1c35e5e2e6Spec

namespace JapanTaxLaw.ApplyFwd1c35e5e2e6

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1c35e5e2e6
