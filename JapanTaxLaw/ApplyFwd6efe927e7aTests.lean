import JapanTaxLaw.ApplyFwd6efe927e7aSpec

namespace JapanTaxLaw.ApplyFwd6efe927e7a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd6efe927e7a
