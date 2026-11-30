import JapanTaxLaw.ApplyFwd4afa012a1aSpec

namespace JapanTaxLaw.ApplyFwd4afa012a1a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4afa012a1a
