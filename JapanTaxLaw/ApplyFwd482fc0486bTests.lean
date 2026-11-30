import JapanTaxLaw.ApplyFwd482fc0486bSpec

namespace JapanTaxLaw.ApplyFwd482fc0486b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd482fc0486b
