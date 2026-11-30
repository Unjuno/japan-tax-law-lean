import JapanTaxLaw.ApplyFwd0adf6a3c2fSpec

namespace JapanTaxLaw.ApplyFwd0adf6a3c2f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0adf6a3c2f
