import JapanTaxLaw.ApplyFwd2bbdcb8f51Spec

namespace JapanTaxLaw.ApplyFwd2bbdcb8f51

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd2bbdcb8f51
