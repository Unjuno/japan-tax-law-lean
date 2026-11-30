import JapanTaxLaw.ApplyFwd2f26c27a48Spec

namespace JapanTaxLaw.ApplyFwd2f26c27a48

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd2f26c27a48
