import JapanTaxLaw.ApplyFwd62a3eb9ff1Spec

namespace JapanTaxLaw.ApplyFwd62a3eb9ff1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd62a3eb9ff1
