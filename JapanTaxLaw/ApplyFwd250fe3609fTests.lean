import JapanTaxLaw.ApplyFwd250fe3609fSpec

namespace JapanTaxLaw.ApplyFwd250fe3609f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd250fe3609f
