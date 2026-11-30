import JapanTaxLaw.ApplyFwd42a70eb11bSpec

namespace JapanTaxLaw.ApplyFwd42a70eb11b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd42a70eb11b
