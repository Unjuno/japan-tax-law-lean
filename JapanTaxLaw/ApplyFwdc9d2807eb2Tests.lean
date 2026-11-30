import JapanTaxLaw.ApplyFwdc9d2807eb2Spec

namespace JapanTaxLaw.ApplyFwdc9d2807eb2

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc9d2807eb2
