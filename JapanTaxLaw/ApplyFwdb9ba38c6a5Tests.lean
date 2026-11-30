import JapanTaxLaw.ApplyFwdb9ba38c6a5Spec

namespace JapanTaxLaw.ApplyFwdb9ba38c6a5

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb9ba38c6a5
