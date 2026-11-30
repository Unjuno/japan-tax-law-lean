import JapanTaxLaw.ApplyFwd467c71f628Spec

namespace JapanTaxLaw.ApplyFwd467c71f628

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd467c71f628
