import JapanTaxLaw.ApplyFwd0f779489c2Spec

namespace JapanTaxLaw.ApplyFwd0f779489c2

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0f779489c2
