import JapanTaxLaw.ApplyFwd05dcdda33fSpec

namespace JapanTaxLaw.ApplyFwd05dcdda33f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd05dcdda33f
