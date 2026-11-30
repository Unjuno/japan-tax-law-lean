import JapanTaxLaw.ApplyFwdae5b028c92Spec

namespace JapanTaxLaw.ApplyFwdae5b028c92

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdae5b028c92
