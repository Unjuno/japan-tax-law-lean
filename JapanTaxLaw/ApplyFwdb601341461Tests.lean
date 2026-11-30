import JapanTaxLaw.ApplyFwdb601341461Spec

namespace JapanTaxLaw.ApplyFwdb601341461

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb601341461
