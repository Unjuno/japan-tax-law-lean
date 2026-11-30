import JapanTaxLaw.ApplyFwdb0945ba271Spec

namespace JapanTaxLaw.ApplyFwdb0945ba271

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb0945ba271
