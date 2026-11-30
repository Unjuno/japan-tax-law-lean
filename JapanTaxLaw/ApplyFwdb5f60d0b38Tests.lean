import JapanTaxLaw.ApplyFwdb5f60d0b38Spec

namespace JapanTaxLaw.ApplyFwdb5f60d0b38

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb5f60d0b38
