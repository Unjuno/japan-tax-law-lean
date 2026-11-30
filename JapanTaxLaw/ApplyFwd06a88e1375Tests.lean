import JapanTaxLaw.ApplyFwd06a88e1375Spec

namespace JapanTaxLaw.ApplyFwd06a88e1375

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd06a88e1375
