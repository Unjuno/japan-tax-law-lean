import JapanTaxLaw.ApplyFwdbd2e22a83bSpec

namespace JapanTaxLaw.ApplyFwdbd2e22a83b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdbd2e22a83b
