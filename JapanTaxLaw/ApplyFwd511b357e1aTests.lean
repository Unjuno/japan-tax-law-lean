import JapanTaxLaw.ApplyFwd511b357e1aSpec

namespace JapanTaxLaw.ApplyFwd511b357e1a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd511b357e1a
