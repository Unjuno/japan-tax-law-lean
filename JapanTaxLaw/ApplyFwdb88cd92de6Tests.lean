import JapanTaxLaw.ApplyFwdb88cd92de6Spec

namespace JapanTaxLaw.ApplyFwdb88cd92de6

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdb88cd92de6
