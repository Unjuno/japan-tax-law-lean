import JapanTaxLaw.ApplyFwdf4c69eb5f7Spec

namespace JapanTaxLaw.ApplyFwdf4c69eb5f7

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdf4c69eb5f7
