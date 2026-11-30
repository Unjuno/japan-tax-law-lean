import JapanTaxLaw.ApplyFwd52791439a5Spec

namespace JapanTaxLaw.ApplyFwd52791439a5

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd52791439a5
