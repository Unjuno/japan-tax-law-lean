import JapanTaxLaw.ApplyFwd429102fb89Spec

namespace JapanTaxLaw.ApplyFwd429102fb89

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd429102fb89
