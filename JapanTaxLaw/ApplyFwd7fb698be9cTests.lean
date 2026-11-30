import JapanTaxLaw.ApplyFwd7fb698be9cSpec

namespace JapanTaxLaw.ApplyFwd7fb698be9c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd7fb698be9c
