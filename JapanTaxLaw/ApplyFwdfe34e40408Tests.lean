import JapanTaxLaw.ApplyFwdfe34e40408Spec

namespace JapanTaxLaw.ApplyFwdfe34e40408

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdfe34e40408
