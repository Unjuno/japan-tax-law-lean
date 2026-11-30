import JapanTaxLaw.ApplyFwd04436b2108Spec

namespace JapanTaxLaw.ApplyFwd04436b2108

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd04436b2108
