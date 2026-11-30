import JapanTaxLaw.ApplyFwdc526da2d23Spec

namespace JapanTaxLaw.ApplyFwdc526da2d23

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc526da2d23
