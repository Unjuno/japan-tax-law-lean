import JapanTaxLaw.ApplyFwde7e34b3a3cSpec

namespace JapanTaxLaw.ApplyFwde7e34b3a3c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwde7e34b3a3c
