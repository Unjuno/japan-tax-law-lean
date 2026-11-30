import JapanTaxLaw.ApplyFwd22802eed5aSpec

namespace JapanTaxLaw.ApplyFwd22802eed5a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd22802eed5a
