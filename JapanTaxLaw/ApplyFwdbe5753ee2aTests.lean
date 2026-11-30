import JapanTaxLaw.ApplyFwdbe5753ee2aSpec

namespace JapanTaxLaw.ApplyFwdbe5753ee2a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdbe5753ee2a
