import JapanTaxLaw.ApplyFwd1e9d301579Spec

namespace JapanTaxLaw.ApplyFwd1e9d301579

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1e9d301579
