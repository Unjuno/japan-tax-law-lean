import JapanTaxLaw.ApplyFwd2377f85c0cSpec

namespace JapanTaxLaw.ApplyFwd2377f85c0c

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd2377f85c0c
