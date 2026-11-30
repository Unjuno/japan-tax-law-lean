import JapanTaxLaw.ApplyFwd7efad382acSpec

namespace JapanTaxLaw.ApplyFwd7efad382ac

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd7efad382ac
