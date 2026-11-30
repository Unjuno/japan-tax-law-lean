import JapanTaxLaw.ApplyFwd8f5fc4cc8fSpec

namespace JapanTaxLaw.ApplyFwd8f5fc4cc8f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd8f5fc4cc8f
