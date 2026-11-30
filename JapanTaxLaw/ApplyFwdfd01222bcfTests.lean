import JapanTaxLaw.ApplyFwdfd01222bcfSpec

namespace JapanTaxLaw.ApplyFwdfd01222bcf

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdfd01222bcf
