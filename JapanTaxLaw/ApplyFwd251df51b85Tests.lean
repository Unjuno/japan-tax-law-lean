import JapanTaxLaw.ApplyFwd251df51b85Spec

namespace JapanTaxLaw.ApplyFwd251df51b85

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd251df51b85
