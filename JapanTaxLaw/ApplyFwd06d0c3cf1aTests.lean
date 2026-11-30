import JapanTaxLaw.ApplyFwd06d0c3cf1aSpec

namespace JapanTaxLaw.ApplyFwd06d0c3cf1a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd06d0c3cf1a
