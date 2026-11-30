import JapanTaxLaw.ApplyFwd0993f539d0Spec

namespace JapanTaxLaw.ApplyFwd0993f539d0

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0993f539d0
