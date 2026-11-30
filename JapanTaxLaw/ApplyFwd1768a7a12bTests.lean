import JapanTaxLaw.ApplyFwd1768a7a12bSpec

namespace JapanTaxLaw.ApplyFwd1768a7a12b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd1768a7a12b
