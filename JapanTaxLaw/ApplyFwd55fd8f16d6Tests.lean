import JapanTaxLaw.ApplyFwd55fd8f16d6Spec

namespace JapanTaxLaw.ApplyFwd55fd8f16d6

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd55fd8f16d6
