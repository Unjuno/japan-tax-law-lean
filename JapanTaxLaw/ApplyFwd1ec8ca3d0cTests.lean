import JapanTaxLaw.ApplyFwd1ec8ca3d0cSpec

namespace JapanTaxLaw.ApplyFwd1ec8ca3d0c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1ec8ca3d0c
