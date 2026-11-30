import JapanTaxLaw.ApplyFwd0f154785fbSpec

namespace JapanTaxLaw.ApplyFwd0f154785fb

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0f154785fb
