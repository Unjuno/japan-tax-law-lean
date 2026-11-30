import JapanTaxLaw.ApplyFwdcf04dc2dcbSpec

namespace JapanTaxLaw.ApplyFwdcf04dc2dcb

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdcf04dc2dcb
