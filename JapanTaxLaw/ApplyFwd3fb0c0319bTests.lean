import JapanTaxLaw.ApplyFwd3fb0c0319bSpec

namespace JapanTaxLaw.ApplyFwd3fb0c0319b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3fb0c0319b
