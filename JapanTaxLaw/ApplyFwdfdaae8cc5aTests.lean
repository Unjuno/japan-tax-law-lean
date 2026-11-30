import JapanTaxLaw.ApplyFwdfdaae8cc5aSpec

namespace JapanTaxLaw.ApplyFwdfdaae8cc5a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdfdaae8cc5a
