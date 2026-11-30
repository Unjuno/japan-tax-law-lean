import JapanTaxLaw.ApplyFwdaffd6b7a1fSpec

namespace JapanTaxLaw.ApplyFwdaffd6b7a1f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdaffd6b7a1f
