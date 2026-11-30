import JapanTaxLaw.ApplyFwd94bbabc686Spec

namespace JapanTaxLaw.ApplyFwd94bbabc686

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd94bbabc686
