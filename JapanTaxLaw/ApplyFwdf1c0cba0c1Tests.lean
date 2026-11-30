import JapanTaxLaw.ApplyFwdf1c0cba0c1Spec

namespace JapanTaxLaw.ApplyFwdf1c0cba0c1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf1c0cba0c1
