import JapanTaxLaw.ApplyFwd3a59e27d6dSpec

namespace JapanTaxLaw.ApplyFwd3a59e27d6d

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd3a59e27d6d
