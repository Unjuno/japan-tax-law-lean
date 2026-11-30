import JapanTaxLaw.ApplyFwd203d94f68aSpec

namespace JapanTaxLaw.ApplyFwd203d94f68a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd203d94f68a
