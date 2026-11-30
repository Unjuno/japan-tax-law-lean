import JapanTaxLaw.ApplyFwd74f34db0b1Spec

namespace JapanTaxLaw.ApplyFwd74f34db0b1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd74f34db0b1
