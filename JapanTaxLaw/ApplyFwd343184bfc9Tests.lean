import JapanTaxLaw.ApplyFwd343184bfc9Spec

namespace JapanTaxLaw.ApplyFwd343184bfc9

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd343184bfc9
