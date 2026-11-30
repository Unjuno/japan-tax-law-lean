import JapanTaxLaw.ApplyFwd45c4c78a8aSpec

namespace JapanTaxLaw.ApplyFwd45c4c78a8a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd45c4c78a8a
