import JapanTaxLaw.ApplyFwd1249b46ca1Spec

namespace JapanTaxLaw.ApplyFwd1249b46ca1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1249b46ca1
