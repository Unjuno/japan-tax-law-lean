import JapanTaxLaw.ApplyFwd381aaf2658Spec

namespace JapanTaxLaw.ApplyFwd381aaf2658

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd381aaf2658
