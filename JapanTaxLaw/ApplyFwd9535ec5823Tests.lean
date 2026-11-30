import JapanTaxLaw.ApplyFwd9535ec5823Spec

namespace JapanTaxLaw.ApplyFwd9535ec5823

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd9535ec5823
