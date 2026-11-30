import JapanTaxLaw.ApplyFwd32035205b3Spec

namespace JapanTaxLaw.ApplyFwd32035205b3

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd32035205b3
