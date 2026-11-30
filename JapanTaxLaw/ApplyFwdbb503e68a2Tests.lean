import JapanTaxLaw.ApplyFwdbb503e68a2Spec

namespace JapanTaxLaw.ApplyFwdbb503e68a2

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdbb503e68a2
