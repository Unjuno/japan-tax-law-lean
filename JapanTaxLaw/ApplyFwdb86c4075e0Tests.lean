import JapanTaxLaw.ApplyFwdb86c4075e0Spec

namespace JapanTaxLaw.ApplyFwdb86c4075e0

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb86c4075e0
