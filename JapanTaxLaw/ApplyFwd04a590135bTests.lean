import JapanTaxLaw.ApplyFwd04a590135bSpec

namespace JapanTaxLaw.ApplyFwd04a590135b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd04a590135b
