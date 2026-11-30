import JapanTaxLaw.ApplyFwdc5e63701e3Spec

namespace JapanTaxLaw.ApplyFwdc5e63701e3

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc5e63701e3
