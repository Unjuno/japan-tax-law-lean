import JapanTaxLaw.ApplyFwdeee10b066bSpec

namespace JapanTaxLaw.ApplyFwdeee10b066b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdeee10b066b
