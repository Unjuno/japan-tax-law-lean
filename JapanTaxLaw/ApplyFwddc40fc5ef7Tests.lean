import JapanTaxLaw.ApplyFwddc40fc5ef7Spec

namespace JapanTaxLaw.ApplyFwddc40fc5ef7

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwddc40fc5ef7
