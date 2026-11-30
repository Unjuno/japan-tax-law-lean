import JapanTaxLaw.ApplyFwdb7d86cbf00Spec

namespace JapanTaxLaw.ApplyFwdb7d86cbf00

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb7d86cbf00
