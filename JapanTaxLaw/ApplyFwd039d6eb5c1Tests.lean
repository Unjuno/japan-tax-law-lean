import JapanTaxLaw.ApplyFwd039d6eb5c1Spec

namespace JapanTaxLaw.ApplyFwd039d6eb5c1

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd039d6eb5c1
