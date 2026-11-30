import JapanTaxLaw.ApplyFwd7356e5875bSpec

namespace JapanTaxLaw.ApplyFwd7356e5875b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd7356e5875b
