import JapanTaxLaw.ApplyFwd3ee4cc801dSpec

namespace JapanTaxLaw.ApplyFwd3ee4cc801d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3ee4cc801d
