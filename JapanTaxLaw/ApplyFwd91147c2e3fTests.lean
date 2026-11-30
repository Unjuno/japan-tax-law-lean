import JapanTaxLaw.ApplyFwd91147c2e3fSpec

namespace JapanTaxLaw.ApplyFwd91147c2e3f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd91147c2e3f
