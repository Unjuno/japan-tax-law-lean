import JapanTaxLaw.ApplyFwd3a1360966fSpec

namespace JapanTaxLaw.ApplyFwd3a1360966f

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3a1360966f
